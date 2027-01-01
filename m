From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospike: 8.0.0.10 -> 8.2.0.1
Date: Fri, 01 Jan 2027 16:35:46 +0000
Message-ID: <610214.patch.fddeb9fd35b9@nixpkgs.nixlore.dev>
In-Reply-To: <610214@nixpkgs.nixlore.dev>
References: <610214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610214/commits/fddeb9fd35b9aafdf9fc4855c19394e7b072ee53
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #600784.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214 Free)
---
 pkgs/by-name/ae/aerospike/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aerospike/package.nix b/pkgs/by-name/ae/aerospike/package.nix
index 1818ad0f0e60..52a47d0e0184 100644
--- a/pkgs/by-name/ae/aerospike/package.nix
+++ b/pkgs/by-name/ae/aerospike/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aerospike-server";
-  version = "8.0.0.10";
+  version = "8.2.0.1";
 
   src = fetchFromGitHub {
     owner = "aerospike";
     repo = "aerospike-server";
     rev = finalAttrs.version;
-    hash = "sha256-RZqlU6vF8w/w8YZRmDV1x/X6tMQ+I1HEwx2WA3zS7mc=";
+    hash = "sha256-EteAq4bpVulCriGJM2HWvUvCKWMCn3IUupTqs7lBPzA=";
     fetchSubmodules = true;
   };
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     patchShebangs build/gen_version
     substituteInPlace build/gen_version \
-      --replace-fail 'VERSION="$(git describe --abbrev=7)"' 'VERSION="${finalAttrs.version}"' \
+      --replace-fail 'VERSION="$(bash "$SCRIPT_DIR/version" -v)"' 'VERSION="${finalAttrs.version}"' \
       --replace-fail 'CE_SHA="$(git rev-parse HEAD)"' 'CE_SHA="${finalAttrs.version}"' \
       --replace-fail '$(date)' '$(date -u -d "@$SOURCE_DATE_EPOCH" 2>/dev/null || date -u -r "$SOURCE_DATE_EPOCH")'
     patchShebangs build/os_version
