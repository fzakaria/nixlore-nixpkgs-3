From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] idris2: init at unstable-2019-10-13
Date: Mon, 14 Oct 2019 14:00:14 +0000
Message-ID: <71125.patch.7e765d36651b@nixpkgs.nixlore.dev>
In-Reply-To: <71125@nixpkgs.nixlore.dev>
References: <71125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71125/commits/7e765d36651bd32751238af41e8298231da6e2b2
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/default.nix    |  2 ++
 .../idris2/0001-optimization.patch            | 16 +++++++++
 .../idris2/0010-disable-network-test.patch    | 13 +++++++
 .../idris-modules/idris2/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 5 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/idris-modules/idris2/0001-optimization.patch
 create mode 100644 pkgs/development/idris-modules/idris2/0010-disable-network-test.patch
 create mode 100644 pkgs/development/idris-modules/idris2/default.nix

diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
index 074a260b8169..91c4c1ac55ea 100644
--- a/pkgs/development/idris-modules/default.nix
+++ b/pkgs/development/idris-modules/default.nix
@@ -113,6 +113,8 @@
 
     iaia = callPackage ./iaia.nix {};
 
+    idris2 = callPackage ./idris2 {};
+
     idrishighlighter = callPackage ./idrishighlighter.nix {};
 
     idrisscript = callPackage ./idrisscript.nix {};
diff --git a/pkgs/development/idris-modules/idris2/0001-optimization.patch b/pkgs/development/idris-modules/idris2/0001-optimization.patch
new file mode 100644
index 000000000000..df75606773a8
--- /dev/null
+++ b/pkgs/development/idris-modules/idris2/0001-optimization.patch
@@ -0,0 +1,16 @@
+diff --git a/idris2.ipkg b/idris2.ipkg
+index 6963bdc..457c353 100644
+--- a/idris2.ipkg
++++ b/idris2.ipkg
+@@ -124,9 +124,9 @@ modules =
+ 
+ sourcedir = src
+ executable = idris2
+--- opts = "--cg-opt -O2 --partial-eval"
++opts = "--cg-opt -O2 --partial-eval"
+ -- opts = "--cg-opt -pg --partial-eval"
+-opts = "--partial-eval"
++-- opts = "--partial-eval"
+ -- opts = "--partial-eval --cg-opt -lws2_32" -- windows
+ 
+ main = Idris.Main
diff --git a/pkgs/development/idris-modules/idris2/0010-disable-network-test.patch b/pkgs/development/idris-modules/idris2/0010-disable-network-test.patch
new file mode 100644
index 000000000000..1567fce22193
--- /dev/null
+++ b/pkgs/development/idris-modules/idris2/0010-disable-network-test.patch
@@ -0,0 +1,13 @@
+diff --git a/libs/network/Makefile b/libs/network/Makefile
+index 6fb6610..0acc711 100644
+--- a/libs/network/Makefile
++++ b/libs/network/Makefile
+@@ -50,7 +50,7 @@ test: build test.c
+ 	cp $(DYLIBTARGET) lib$(DYLIBTARGET) # to make C linker happy
+ 	$(CC) -o network-tests -L. -I. test.c -l$(LIBNAME)
+ 	LD_LIBRARY_PATH=. ./network-tests
+-	./lib-tests
++	# ./lib-tests
+ 
+ $(OBJS): $(HDRS)
+ 
diff --git a/pkgs/development/idris-modules/idris2/default.nix b/pkgs/development/idris-modules/idris2/default.nix
new file mode 100644
index 000000000000..08abfd51f1c1
--- /dev/null
+++ b/pkgs/development/idris-modules/idris2/default.nix
@@ -0,0 +1,35 @@
+{ build-idris-package
+, fetchFromGitHub
+, contrib
+, lib
+, optimized ? true
+}:
+build-idris-package rec {
+  name = "idris2";
+  version = "unstable-2019-10-13";
+
+  idrisDeps = [ contrib ];
+
+  src = fetchFromGitHub {
+    owner = "edwinb";
+    repo = name;
+    rev = "4e019d80937a2209cc920bb651fd088b12406463";
+    sha256 = "0y3dp2llbzdiwmm6x737srz7n441c3rjx7f1wpc4bqqmc1xh0n9m";
+  };
+
+  buildPhase = ''
+    env PREFIX="$out" make install
+  '';
+
+  patches =
+    # If we want an optimized binary (mentioned in the README)
+    lib.optional optimized ./0001-optimization.patch
+    # The Nix sandbox blocks the network tests, so we patch them out.
+    ++ [ ./0010-disable-network-test.patch ];
+
+  meta = with lib; {
+    description = "A dependently typed programming language, a successor to Idris";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4822e8fc4b0d..8067acfc2f1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8013,6 +8013,8 @@ in
 
   idris = idrisPackages.with-packages [ idrisPackages.base ] ;
 
+  idris2 = idrisPackages.idris2;
+
   intel-graphics-compiler = callPackage ../development/compilers/intel-graphics-compiler { };
 
   intercal = callPackage ../development/compilers/intercal { };
