From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screamingfrogseospider: init at 12.4
Date: Fri, 26 Jul 2019 21:02:27 +0000
Message-ID: <65437.patch.737fda2de531@nixpkgs.nixlore.dev>
In-Reply-To: <65437@nixpkgs.nixlore.dev>
References: <65437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65437/commits/737fda2de531b53826e1303317c7ea51dea0988d
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/screamingfrogseospider/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/screamingfrogseospider/default.nix

diff --git a/pkgs/tools/misc/screamingfrogseospider/default.nix b/pkgs/tools/misc/screamingfrogseospider/default.nix
new file mode 100644
index 000000000000..ad2943d9f538
--- /dev/null
+++ b/pkgs/tools/misc/screamingfrogseospider/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchurl, dpkg, oraclejre  }:
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  version = "12.4";
+  name = "screamingfrogseospider-${version}";
+  src = fetchurl {
+    url = "https://download.screamingfrog.co.uk/products/seo-spider/screamingfrogseospider_${version}_all.deb";
+    sha256 = "587167924f8d4914adbf0c122c190aafdafcd388353d6fca3449dcae8c148814";
+  };
+  buildInputs = [ dpkg ];
+  unpackPhase = "dpkg -X $src .";
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R . $out/
+    substituteInPlace $out/usr/bin/screamingfrogseospider \
+        --replace '/usr/share/screamingfrogseospider/jre/' "${oraclejre}/" \
+        --replace '-jar /usr/share/' "-jar $out/usr/share/" \
+        --replace '-Djava.ext.dirs=' '-classpath '
+    ln -s $out/usr/bin/screamingfrogseospider $out/bin/screamingfrogseospider
+    rm -rf $out/usr/share/screamingfrogseospider/tmp
+  '';
+    meta = {
+      description = "Screaming Frog SEO Spider Tool";
+      homepage = https://www.screamingfrog.co.uk/;
+      license = licenses.unfree;
+      platforms = [ "x86_64-linux" "i686-linux"];
+      maintainers = with maintainers; [ melling ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb8fe3285247..ae769c955703 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25798,4 +25798,6 @@ in
 
   kcli = callPackage ../development/tools/kcli {};
 
+  screamingfrogseospider = callPackage ../tools/misc/screamingfrogseospider {};
+
 }
