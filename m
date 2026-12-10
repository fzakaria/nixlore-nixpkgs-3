From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: 14.0.0 -> 15.2.0
Date: Thu, 10 Dec 2026 17:48:13 +0000
Message-ID: <600440.patch.76f1691abb84@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440/commits/76f1691abb84fdc973618af6bc1656cbc99041d4
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210174813.SLTQfWgqtrKq7oc188xSUypZp1UaDKbArGGYf4VpE9Y@z>

---
 pkgs/by-name/ta/tauon/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index c21f238c3416..bb1cb4b8dd25 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -31,14 +31,15 @@
   pulseaudio,
   rustPlatform,
   withDiscordRPC ? true,
+  withTransliteration ? true,
 }:
 let
-  version = "14.0.0";
+  version = "15.2.0";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
+    hash = "sha256-MVOjSNZqs4anroGaeeUMRuzeHU2GVwYSiJtQtGxr5gM=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -135,9 +136,12 @@ python3Packages.buildPythonApplication {
       setproctitle
       tidalapi
       unidecode
+      watchdog
       zeroconf
     ]
     ++ lib.optional withDiscordRPC pypresence
+    # ~400MB with DB
+    ++ lib.optional withTransliteration janome
     ++ lib.optional stdenv.hostPlatform.isLinux dbus-python;
 
   makeWrapperArgs = [
