From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binder: init at 2017-03-27
Date: Thu, 20 Apr 2017 20:26:04 +0000
Message-ID: <25065.patch.680b9caaf770@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065/commits/680b9caaf770935a3ea813e4253cbee4d1b62c3a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/bindings/binder/default.nix         | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/tools/bindings/binder/default.nix

diff --git a/pkgs/development/tools/bindings/binder/default.nix b/pkgs/development/tools/bindings/binder/default.nix
new file mode 100644
index 000000000000..977ad4dd9d59
--- /dev/null
+++ b/pkgs/development/tools/bindings/binder/default.nix
@@ -0,0 +1,60 @@
+{ runCommand
+, fetchFromGitHub
+, llvmPackages_38
+}:
+
+# Installation instructions
+# http://cppbinder.readthedocs.io/en/latest/install.html
+
+let
+  # Binder source
+  version = "2017-03-27";
+
+  # Binder source in tarball including required CMakeLists.txt
+  binder_packaged_src = let
+    binder_src = fetchFromGitHub {
+      owner = "RosettaCommons";
+      repo = "binder";
+      rev = "dababfe3e12569ac4371502286811e6fb1926ef3";
+      sha256 = "04bldqg6v0cbb42rjv12zwl56rx7nkvlm5xwm5hi3qva5z7i535b";
+      #name = src_name;
+    };
+    # Because of an issue with the vendored copy of fmt we use
+    # an original version.
+    # https://github.com/RosettaCommons/binder/issues/19
+    fmt_src = fetchFromGitHub {
+      owner = "fmtlib";
+      repo = "fmt";
+      rev = "3.0.1";
+      sha256 = "1r5lrdkfk0ljbwxnq5jhx6cdli83a8lixrgnzg0xamwjn4v4mm6w";
+    };
+    # Our clang expression expects the following name clang-tools-extra-*
+    binder_src_name = "clang-tools-extra-binder";
+
+   in runCommand (binder_src_name + ".tar.gz") {} ''
+     unpackFile ${fmt_src}
+     unpackFile ${binder_src}
+     mv fmt* fmt
+     mv binder* binder
+     chmod -R u+w fmt
+     chmod -R u+w binder
+
+     rm -rf binder/binder/fmt
+     cp -r fmt/fmt binder/binder/fmt
+     echo 'add_subdirectory(binder)' > binder/CMakeLists.txt
+
+     mv binder ${binder_src_name}
+     tar -zcf $out ${binder_src_name}
+  '';
+
+in (llvmPackages_38.clang-unwrapped.override {
+#   inherit python;
+  clang-tools-extra_src = binder_packaged_src;
+}).overrideAttrs (old: {
+  name = "binder-${version}";
+  NIX_CFLAGS_COMPILE="-fexceptions";
+
+  postInstall = old.postInstall + ''
+    mv bin/binder $out/bin/binder
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ac1143b0dc5..78beef3f0b4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1152,6 +1152,8 @@ with pkgs;
 
   atool = callPackage ../tools/archivers/atool { };
 
+  binder = callPackage ../development/tools/bindings/binder { };
+
   bsc = callPackage ../tools/compression/bsc { };
 
   bzip2 = callPackage ../tools/compression/bzip2 { };
