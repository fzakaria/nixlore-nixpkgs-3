From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] it is building now
Date: Tue, 30 Jul 2019 20:34:28 +0000
Message-ID: <65613.patch.f92dc24ac3ef@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613/commits/f92dc24ac3ef158d7b40b9b591d5155ecb8afc6b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-remove-compiler-monkeypatch.patch  | 28 +++++++++++++++++++
 .../python-modules/datatable/default.nix      |  5 +++-
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/datatable/darwin-remove-compiler-monkeypatch.patch

diff --git a/pkgs/development/python-modules/datatable/darwin-remove-compiler-monkeypatch.patch b/pkgs/development/python-modules/datatable/darwin-remove-compiler-monkeypatch.patch
new file mode 100644
index 000000000000..7cdbfa907241
--- /dev/null
+++ b/pkgs/development/python-modules/datatable/darwin-remove-compiler-monkeypatch.patch
@@ -0,0 +1,28 @@
+diff --git a/setup.py b/setup.py
+index 58fc875..8032561 100644
+--- a/setup.py
++++ b/setup.py
+@@ -141,23 +141,6 @@ if cmd in ("build", "bdist_wheel", "build_ext", "install"):
+     extra_link_args = get_extra_link_args()
+     cpp_files = get_c_sources("c")
+ 
+-    with TaskContext("Copy dynamic libraries") as log:
+-        # Copy system libraries into the datatable/lib folder, so that they can
+-        # be packaged with the wheel
+-        libs = find_linked_dynamic_libraries()
+-        for libpath in libs:
+-            trgfile = os.path.join("datatable", "lib",
+-                                   os.path.basename(libpath))
+-            if os.path.exists(trgfile):
+-                log.info("File %s already exists, skipped" % trgfile)
+-            else:
+-                log.info("Copying %s to %s" % (libpath, trgfile))
+-                shutil.copy(libpath, trgfile)
+-
+-    if ismacos():
+-        monkey_patch_compiler()
+-
+-
+ # Create the git version file
+ if cmd in ("build", "sdist", "bdist_wheel", "install"):
+     make_git_version_file(True)
diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 9f81d328fa36..b2bfad4f25d7 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -21,7 +21,10 @@ buildPythonPackage rec {
     sha256 = "1s8z81zffrckvdwrrl0pkjc7gsdvjxw59xgg6ck81dl7gkh5grjk";
   };
 
-  patches = lib.optionals stdenv.isDarwin [ ./fix-darwin-build.patch ];
+  patches = lib.optionals stdenv.isDarwin [
+    ./fix-darwin-build.patch
+    ./darwin-remove-compiler-monkeypatch.patch
+  ];
 
   postPatch = lib.optionalString stdenv.isDarwin ''
     substituteInPlace ci/setup_utils.py \
