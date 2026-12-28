From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libcaca: use tag / lib.enableFeature
Date: Mon, 28 Dec 2026 22:51:12 +0000
Message-ID: <608701.patch.5a37b9c9cf31@nixpkgs.nixlore.dev>
In-Reply-To: <608701@nixpkgs.nixlore.dev>
References: <608701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608701/commits/5a37b9c9cf310fab0a69918903a7a2f97d0200d1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcaca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcaca/package.nix b/pkgs/by-name/li/libcaca/package.nix
index fb46b6223672..4301a948305c 100644
--- a/pkgs/by-name/li/libcaca/package.nix
+++ b/pkgs/by-name/li/libcaca/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "cacalabs";
     repo = "libcaca";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-N0Lfi0d4kjxirEbIjdeearYWvStkKMyV6lgeyNKXcVw=";
   };
 
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    (if x11Support then "--enable-x11" else "--disable-x11")
+    (lib.enableFeature x11Support "x11")
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Suppresses a build failure building Cocoa support due to accessing private ivar `_running`,
