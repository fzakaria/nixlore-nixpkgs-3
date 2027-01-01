From: "Isaac Duke" <89865565+irduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpisp: fix path to default config
Date: Fri, 01 Jan 2027 21:48:43 +0000
Message-ID: <610314.patch.b4f0ffed63ab@nixpkgs.nixlore.dev>
In-Reply-To: <610314@nixpkgs.nixlore.dev>
References: <610314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610314/commits/b4f0ffed63ab14cb4a562767e67d43b11b3137be
X-GitHub-Login: irduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/li/libpisp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libpisp/package.nix b/pkgs/by-name/li/libpisp/package.nix
index 7fa84f5675dd..57ccea177dc0 100644
--- a/pkgs/by-name/li/libpisp/package.nix
+++ b/pkgs/by-name/li/libpisp/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hzJA8hoOXf2Lswwz9t0StJ9JJP8ICWJlstzSsli4Yqs=";
   };
 
+  # libpisp takes a RUNPATH to mean that it is not installed, and then looks for its
+  # default config next to the library instead of in $out/share/libpisp.
+  postPatch = ''
+    substituteInPlace src/libpisp/backend/backend_default_config.cpp \
+      --replace-fail "return false;" "return true;"
+  '';
+
   nativeBuildInputs = [
     pkg-config
     meson
