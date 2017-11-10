From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] fixes for nix-shell
Date: Fri, 10 Nov 2017 02:23:06 +0000
Message-ID: <31463.patch.4a55e654a0b2@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/4a55e654a0b258f078fbffdb52d8e34e4cfb30c9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 983d553c8485..242f9bc53839 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -90,7 +90,7 @@ let
 
       preUnpack = ''
         mkdir build
-        export buildRoot="$(pwd)/build"
+        export buildRoot="$PWD/build"
       '';
 
       patches = map (p: p.patch) kernelPatches;
@@ -109,8 +109,8 @@ let
 
           # assume we are in the $sourceRoot folder
           echo "buildRoot is not set"
-          mkdir -p ../build
-          export buildRoot=$(pwd)/../build
+          mkdir build
+          export buildRoot="$PWD/build"
         fi
 
         ln -sv ${configfile} $buildRoot/.config
