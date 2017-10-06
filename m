From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Use build type parameter
Date: Fri, 06 Oct 2017 10:10:27 +0000
Message-ID: <30156.patch.d855091fb38b@nixpkgs.nixlore.dev>
In-Reply-To: <30156@nixpkgs.nixlore.dev>
References: <30156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30156/commits/d855091fb38b6774085ff1281d1e5ee575146810
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/coreclr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/coreclr/default.nix b/pkgs/development/compilers/coreclr/default.nix
index 77218018cd8f..592eaf38d87a 100644
--- a/pkgs/development/compilers/coreclr/default.nix
+++ b/pkgs/development/compilers/coreclr/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     runHook preBuild
-    ./build.sh $BuildArch Release
+    ./build.sh $BuildArch $BuildType
     runHook postBuild
   '';
 
