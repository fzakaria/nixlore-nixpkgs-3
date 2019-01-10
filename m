From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 18:21:47 +0000
Message-ID: <53769.patch.6eb676cb171f@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769/commits/6eb676cb171f59811e5979496b9c5ee86f15deef
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bftools/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index c64ae3d06ded..8dd8286d62e8 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -11,7 +11,15 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp $(find ./* -maxdepth 1 ! -path "*.bat") $out/bin
+    mkdir $out/libexec
+    mkdir -p $out/share/java
+    cp $(find . -maxdepth 1 -perm -111 -type f) $out/bin
+    cp ./*.sh $out/libexec
+    cp ./*.jar $out/share/java
+    for file in $out/bin/*; do
+      substituteInPlace $file --replace "\$BF_DIR" $out/libexec
+    done
+    substituteInPlace $out/libexec/bf.sh --replace "\$BF_JAR_DIR" $out/share/java
   '';
 
   postFixup = ''
