From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] New package: moreutils-0.54
Date: Sun, 14 Dec 2014 11:50:26 +0000
Message-ID: <5327.patch.421b3ebe25b3@nixpkgs.nixlore.dev>
In-Reply-To: <5327@nixpkgs.nixlore.dev>
References: <5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5327/commits/421b3ebe25b366b91dd8b0be94468a908c9e9858
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/moreutils/default.nix | 30 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  5 +++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/moreutils/default.nix

diff --git a/pkgs/tools/misc/moreutils/default.nix b/pkgs/tools/misc/moreutils/default.nix
new file mode 100644
index 000000000000..4c7bb9ad77e1
--- /dev/null
+++ b/pkgs/tools/misc/moreutils/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, libxml2, libxslt, docbook-xsl, perl, IPCRun, TimeDate, TimeDuration, makeWrapper }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  name = "moreutils-${version}";
+  version = "0.54";
+
+  src = fetchurl {
+    url = "http://ftp.de.debian.org/debian/pool/main/m/moreutils/moreutils_${version}.orig.tar.gz";
+    sha256 = "17sj7d4l69gc7l17awwvq44rl137qc0lmi41z04apj5vdd6iqa2h";
+  };
+
+  preBuild = ''
+    substituteInPlace Makefile --replace /usr/share/xml/docbook/stylesheet/docbook-xsl ${docbook-xsl}/xml/xsl/docbook
+  '';
+
+  buildInputs = [ libxml2 libxslt docbook-xsl makeWrapper ];
+
+  propagatedBuildInputs = [ perl IPCRun TimeDate TimeDuration ];
+
+  installFlags = "PREFIX=$(out)";
+
+  postInstall = "wrapProgram $out/bin/chronic --prefix PERL5LIB : $PERL5LIB";
+
+  meta = {
+    description = "Growing collection of the unix tools that nobody thought to write long ago when unix was young.";
+    homepage = https://joeyh.name/code/moreutils/;
+    maintainers = with maintainers; [ koral ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f806f6eb5c4..7e5425d1ebd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1768,6 +1768,11 @@ let
 
   monit = callPackage ../tools/system/monit { };
 
+  moreutils = callPackage ../tools/misc/moreutils {
+    inherit (perlPackages) IPCRun TimeDate TimeDuration;
+    docbook-xsl = docbook_xsl;
+  };
+
   mosh = callPackage ../tools/networking/mosh {
     inherit (perlPackages) IOTty;
   };
