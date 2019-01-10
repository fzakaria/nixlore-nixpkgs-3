From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] bftools: fix runtime, refactor installPhase
Date: Thu, 10 Jan 2019 18:21:48 +0000
Message-ID: <53769.patch.9b4728d50a4f@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769/commits/9b4728d50a4f99bf28439fa97ebe72724505806a
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bftools/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index 8dd8286d62e8..24a6e052df9e 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -10,12 +10,15 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    mkdir -p $out/bin
+    find . -maxdepth 1 -perm -111 -type f -not -name "*.sh" \
+      -exec install -vD {} "$out"/bin/{} \;
+
     mkdir $out/libexec
     mkdir -p $out/share/java
-    cp $(find . -maxdepth 1 -perm -111 -type f) $out/bin
+
     cp ./*.sh $out/libexec
     cp ./*.jar $out/share/java
+
     for file in $out/bin/*; do
       substituteInPlace $file --replace "\$BF_DIR" $out/libexec
     done
@@ -23,8 +26,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    chmod +x $out/bin/bf.sh
-    wrapProgram $out/bin/bf.sh --prefix PATH : "${lib.makeBinPath [ jre ]}"
+    wrapProgram $out/libexec/bf.sh --prefix PATH : "${lib.makeBinPath [ jre ]}"
   '';
 
   nativeBuildInputs = [ makeWrapper ];
