From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rename patch to diff
Date: Thu, 02 Jan 2020 16:28:06 +0000
Message-ID: <76828.patch.5992faba2894@nixpkgs.nixlore.dev>
In-Reply-To: <76828@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828/commits/5992faba289473e9058822e5db9c3807b420eb68
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/hack_parallel/default.nix   |  2 +-
 .../hack_parallel/dune-static-libs.diff       | 24 +++++++++++++++++++
 .../hack_parallel/dune-static-libs.patch      | 24 -------------------
 3 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.diff
 delete mode 100644 pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch

diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
index c299be12581a..907dd940b57c 100644
--- a/pkgs/development/ocaml-modules/hack_parallel/default.nix
+++ b/pkgs/development/ocaml-modules/hack_parallel/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   buildInputs = [ core ppx_deriving ppxlib sexplib ];
 
-  patches = [ ./dune-static-libs.patch ];
+  patches = [ ./dune-static-libs.diff ];
 
   meta = with lib; {
     description = "The core parallel and shared memory library used by Hack, Flow, and Pyre";
diff --git a/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.diff b/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.diff
new file mode 100644
index 000000000000..6dc7985db457
--- /dev/null
+++ b/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.diff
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
diff --git a/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch b/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch
deleted file mode 100644
index 6dc7985db457..000000000000
--- a/pkgs/development/ocaml-modules/hack_parallel/dune-static-libs.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/dune b/dune
-index 4f35f18..721b171 100644
---- a/dune
-+++ b/dune
-@@ -1,5 +1,3 @@
--(copy_files# static_libs/*)
--
- (env
-  (dev
-   (flags (:standard -w A-3-4-6-27-29-34-32-35-39-40-41-42-44-45-48-49-50-57))))
-@@ -7,13 +5,8 @@
- (library
-  (name hack_parallel)
-  (public_name hack_parallel)
-- (c_library_flags -L static_libs -l hp)
-  (libraries
-   str
-   core
-   hack_parallel.scheduler
-   hack_parallel.memory))
--
--(install
--  (section lib)
--   (files static_libs/libhp.a))
