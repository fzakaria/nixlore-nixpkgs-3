From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package 'bibtool'.
Date: Mon, 05 Jan 2015 08:31:11 +0000
Message-ID: <5588.patch.b00649c01e9e@nixpkgs.nixlore.dev>
In-Reply-To: <5588@nixpkgs.nixlore.dev>
References: <5588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5588/commits/b00649c01e9ec47d1c950ba7269f6b3d3a71db8c
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bibtool/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/misc/bibtool/default.nix

diff --git a/pkgs/tools/misc/bibtool/default.nix b/pkgs/tools/misc/bibtool/default.nix
new file mode 100644
index 000000000000..db57eeb74e34
--- /dev/null
+++ b/pkgs/tools/misc/bibtool/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, perl }:
+
+stdenv.mkDerivation rec {
+  name = "bibtool-${version}";
+  version = "2.57";
+
+  src = fetchurl {
+    url = "http://www.gerd-neugebauer.de/software/TeX/BibTool/BibTool-${version}.tar.gz";
+    sha256 = "1g3yqywnbg04imkcqx7ypq0din81vcgq90k2xlqih69blbqpfb5y";
+  };
+
+  # Perl for running test suite.
+  buildInputs = [ perl ];
+
+  installTargets = "install install.man";
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    description = "Tool for manipulating BibTeX bibliographies";
+    homepage = http://www.gerd-neugebauer.de/software/TeX/BibTool/index.en.html;
+    license = licenses.gpl1;
+    maintainers = [ maintainers.rycee ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 468bc0839f19..bee96d6485cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -617,6 +617,8 @@ let
     perl = perl516; # Docs fail to build with newer versions
   };
 
+  bibtool = callPackage ../tools/misc/bibtool { };
+
   bindfs = callPackage ../tools/filesystems/bindfs { };
 
   binwalk = callPackage ../tools/misc/binwalk {
