From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] flexibee: moved usr/share files to top of package
Date: Mon, 25 Feb 2019 10:28:56 +0000
Message-ID: <56336.patch.0536d71b6c1f@nixpkgs.nixlore.dev>
In-Reply-To: <56336@nixpkgs.nixlore.dev>
References: <56336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56336/commits/0536d71b6c1f63f29d2c7434f018a51410babfa3
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/flexibee/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/flexibee/default.nix b/pkgs/applications/office/flexibee/default.nix
index 9513e0e2963c..0f32c6055bf1 100644
--- a/pkgs/applications/office/flexibee/default.nix
+++ b/pkgs/applications/office/flexibee/default.nix
@@ -17,14 +17,10 @@ stdenv.mkDerivation {
     mkdir $out
     mkdir $out/bin
 
-    cp -R * $out/
+    cp -R usr/share/flexibee $out/
+    cp usr/bin/flexibee $out/bin/.flexibee-wrapped
 
-    # Remove unused files
-    rm  $out/usr/bin/winstrom
-    rm -R $out/usr/sbin
-    rm -R $out/etc
-
-    makeWrapper $out/usr/bin/flexibee $out/bin/flexibee --set JAVA_HOME ${jre} --set FLEXIBEE_DIR "$out/usr/share/flexibee"
+    makeWrapper $out/bin/.flexibee-wrapped $out/bin/flexibee --set JAVA_HOME ${jre} --set FLEXIBEE_DIR "$out/flexibee"
   '';
 
   meta = {
