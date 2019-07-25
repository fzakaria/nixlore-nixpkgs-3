From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screamingfrogseospider: init at 11.0
Date: Thu, 25 Jul 2019 20:04:01 +0000
Message-ID: <65390.patch.7cef98745639@nixpkgs.nixlore.dev>
In-Reply-To: <65390@nixpkgs.nixlore.dev>
References: <65390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65390/commits/7cef98745639dd8ee526028f9089ff9bbf875452
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/screamingfrogseospider/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/screamingfrogseospider/default.nix

diff --git a/pkgs/tools/misc/screamingfrogseospider/default.nix b/pkgs/tools/misc/screamingfrogseospider/default.nix
new file mode 100644
index 000000000000..80e6f3f42bcc
--- /dev/null
+++ b/pkgs/tools/misc/screamingfrogseospider/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchurl, dpkg, oraclejre }:
+with lib;
+let
+  version = "11.3";
+  url = "https://download.screamingfrog.co.uk/products/seo-spider/screamingfrogseospider_${version}_all.deb";
+  sha256 = "a6a7b9434dadcd0ca5d486df16386ce317ed7d4d2f7acc2730156e13859368f9";
+in stdenv.mkDerivation rec {
+  inherit version;
+  name = "screamingfrogseospider-${version}";
+  src = fetchurl {
+    inherit sha256 url;
+  };
+  buildInputs = [ dpkg ];
+  unpackPhase = "dpkg -X $src .";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R . $out/
+    sed -i 's|/usr/share/screamingfrogseospider/jre/|${oraclejre}/|' $out/usr/bin/screamingfrogseospider
+    sed -i "s|-jar /usr/share/screamingfrogseospider/ScreamingFrogSEOSpider.jar|-jar $out/usr/share/screamingfrogseospider/ScreamingFrogSEOSpider.jar|" $out/usr/bin/screamingfrogseospider
+    sed -i 's/-Djava.ext.dirs=/-classpath /' $out/usr/bin/screamingfrogseospider
+    ln -s $out/usr/bin/screamingfrogseospider $out/bin/screamingfrogseospider
+    rm -rf $out/usr/share/screamingfrogseospider/tmp
+  '';
+    meta = with lib; {
+      description = "Screaming Frog SEO Spider Tool";
+      homepage = https://www.screamingfrog.co.uk/;
+      license = licenses.unfree;
+      platforms = [ "x86_64-linux" "i686-linux"];
+      maintainers = with maintainers; [ melling ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e40497eee0bf..fd7b8601b8bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24495,4 +24495,6 @@ in
   dapper = callPackage ../development/tools/dapper { };
 
   kube3d =  callPackage ../applications/networking/cluster/kube3d {};
+
+  screamingfrogseospider = callPackage ../tools/misc/screamingfrogseospider {};
 }
