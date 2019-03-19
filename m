From: "Eduard Bopp" <eduard.bopp@aepsil0n.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adr-tools: init at 3.0.0
Date: Tue, 19 Mar 2019 12:27:24 +0000
Message-ID: <57901.patch.e7735c164d3e@nixpkgs.nixlore.dev>
In-Reply-To: <57901@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901/commits/e7735c164d3e6b5b6444990b457a203756273498
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/adr-tools/Makefile.patch | 13 ++++++++
 pkgs/tools/misc/adr-tools/default.nix    | 40 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/misc/adr-tools/Makefile.patch
 create mode 100644 pkgs/tools/misc/adr-tools/default.nix

diff --git a/pkgs/tools/misc/adr-tools/Makefile.patch b/pkgs/tools/misc/adr-tools/Makefile.patch
new file mode 100644
index 000000000000..9e85521ee2f5
--- /dev/null
+++ b/pkgs/tools/misc/adr-tools/Makefile.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile b/Makefile
+index 736a0db..68e4685 100644
+--- a/Makefile
++++ b/Makefile
+@@ -17,7 +17,7 @@ $(BUILDDIR)/tests/%.output: tests/%.sh tests/%.expected $(SRC)
+ 	@rm -rf $(dir $@)/$*
+ 	@mkdir -p $(dir $@)/$*
+ 	@(cd $(dir $@)/$* && \
+-	  PATH=/bin:/usr/bin:$(abspath src):$(abspath tests) \
++	  PATH=$(PATH):$(abspath src):$(abspath tests) \
+ 	  ADR_DATE=1992-01-12 \
+ 	  VISUAL= \
+ 	  EDITOR= \
diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
new file mode 100644
index 000000000000..c1989a8af66a
--- /dev/null
+++ b/pkgs/tools/misc/adr-tools/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchFromGitHub, getopt, bashInteractive }:
+
+stdenv.mkDerivation rec {
+  name = "adr-tools-${version}";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "npryce";
+    repo = "adr-tools";
+    rev = "${version}";
+    sha256 = "1igssl6853wagi5050157bbmr9j12703fqfm8cd7gscqwjghnk14";
+  };
+
+  patches = [ ./Makefile.patch ];
+
+  propagatedBuildInputs = [ getopt bashInteractive ];
+
+  buildPhase = ''
+    patchShebangs src/
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    make check
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    cp src/* $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/npryce/adr-tools;
+    description = "Command-line tools for working with Architecture Decision Records";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.aepsil0n ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef0d40f91b1d..f126f82d79da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -545,6 +545,8 @@ in
 
   adminer = callPackage ../servers/adminer { };
 
+  adr-tools = callPackage ../tools/misc/adr-tools { };
+
   advancecomp = callPackage ../tools/compression/advancecomp {};
 
   aefs = callPackage ../tools/filesystems/aefs { };
