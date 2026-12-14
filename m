From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libclipboard: modernize
Date: Mon, 14 Dec 2026 23:27:45 +0000
Message-ID: <602559.patch.7b0880ad974b@nixpkgs.nixlore.dev>
In-Reply-To: <602559@nixpkgs.nixlore.dev>
References: <602559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602559/commits/7b0880ad974b3ebc70928037f0a46e5c660e6364
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libclipboard/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index 90f0992da6d6..b7c5a88a0dca 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jtanx";
     repo = "libclipboard";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-553hNG8QUlt/Aff9EKYr6w279ELr+2MX7nh1SKIklhA=";
   };
 
@@ -35,12 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxdmcp
   ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
+
   outputs = [
     "out"
     "dev"
