From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wp-cli: init at 0.23.1
Date: Sun, 22 May 2016 11:15:42 +0000
Message-ID: <15615.patch.94f64b16dfce@nixpkgs.nixlore.dev>
In-Reply-To: <15615@nixpkgs.nixlore.dev>
References: <15615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15615/commits/94f64b16dfce63474e90d0f2d2d3db436abc0e79
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wp-cli/default.nix | 38 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/wp-cli/default.nix

diff --git a/pkgs/development/tools/wp-cli/default.nix b/pkgs/development/tools/wp-cli/default.nix
new file mode 100644
index 000000000000..418e23eb0e71
--- /dev/null
+++ b/pkgs/development/tools/wp-cli/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, writeText, bash, fetchurl, php }:
+
+let
+  phpIni = writeText "wp-cli-php.ini" ''
+    [Phar]
+    phar.readonly = Off
+  '';
+
+in stdenv.mkDerivation rec {
+  version = "0.23.1";
+  name = "wp-cli-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/wp-cli/wp-cli/releases/download/v${version}/${name}.phar";
+    sha256 = "1sjai8gjsx6j82lsxq9m827bczp4ajnldk6ibj4krcisn9pjva5f";
+  };
+
+  propagatedBuildInputs = [ php ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+
+    cat >$out/bin/wp <<EOF
+    #! ${bash}/bin/bash -e
+    exec ${php}/bin/php -c ${phpIni} -f ${src} "\$@"
+    EOF
+
+    chmod +x $out/bin/wp
+  '';
+
+  meta = {
+    description = "A command line interface for WordPress";
+    maintainers = [ stdenv.lib.maintainers.peterhoeg ];
+    platforms = stdenv.lib.platforms.all;
+    homepage = https://wp-cli.org;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6c488660f56..93196c49c12e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14561,6 +14561,8 @@ in
 
   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
 
+  wp-cli = callPackage ../development/tools/wp-cli { };
+
   retroArchCores =
     let
       cfg = config.retroarch or {};
