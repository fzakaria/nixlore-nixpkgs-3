From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ocamlPackages.hack_parallel: init at 0.1.1
Date: Thu, 02 Jan 2020 16:28:04 +0000
Message-ID: <76828.patch.74e209d15c0e@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828/commits/74e209d15c0e7c63cac33d786b478ea4f66a9464
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/hack_parallel/default.nix   | 32 +++++++++++++++++++
 .../hack_parallel/dune-static-libs.patch      | 24 ++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/hack_parallel/default.nix
 create mode 100644 pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch

diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
new file mode 100644
index 000000000000..c299be12581a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildDunePackage
+, fetchFromGitHub
+, ocaml
+, core
+, ppx_deriving
+, ppxlib
+, sexplib
+}:
+
+buildDunePackage rec {
+  pname = "hack_parallel";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "rvantonder";
+    repo = "hack-parallel";
+    rev = "v${version}";
+    sha256 = "051hbnj4lvvfdb3vs14apl7kwpdn9rbalnllfdc4xnhv3rzzxsyk";
+  };
+
+  buildInputs = [ core ppx_deriving ppxlib sexplib ];
+
+  patches = [ ./dune-static-libs.patch ];
+
+  meta = with lib; {
+    description = "The core parallel and shared memory library used by Hack, Flow, and Pyre";
+    homepage = "https://github.com/rvantonder/hack-parallel";
+    license = licenses.mit;
+    maintainers = with maintainers; [ filalex77 ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch b/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch
new file mode 100644
index 000000000000..6dc7985db457
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch
@@ -0,0 +1,24 @@
+diff --git a/dune b/dune
+index 4f35f18..721b171 100644
+--- a/dune
++++ b/dune
+@@ -1,5 +1,3 @@
+-(copy_files# static_libs/*)
+-
+ (env
+  (dev
+   (flags (:standard -w A-3-4-6-27-29-34-32-35-39-40-41-42-44-45-48-49-50-57))))
+@@ -7,13 +5,8 @@
+ (library
+  (name hack_parallel)
+  (public_name hack_parallel)
+- (c_library_flags -L static_libs -l hp)
+  (libraries
+   str
+   core
+   hack_parallel.scheduler
+   hack_parallel.memory))
+-
+-(install
+-  (section lib)
+-   (files static_libs/libhp.a))
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index c0faba640a26..93935a7d6906 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -377,6 +377,8 @@ let
 
     hacl_x25519 = callPackage ../development/ocaml-modules/hacl_x25519 { };
 
+    hack_parallel = callPackage ../development/ocaml-modules/hack_parallel { };
+
     herelib = callPackage ../development/ocaml-modules/herelib { };
 
     hidapi = callPackage ../development/ocaml-modules/hidapi { };
