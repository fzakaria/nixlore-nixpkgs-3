From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clang-{4,5}: set postBuild to empty string to avoid rebuild for now
Date: Tue, 16 Jan 2018 19:42:57 +0000
Message-ID: <33948.patch.514f67e3a89d@nixpkgs.nixlore.dev>
In-Reply-To: <33948@nixpkgs.nixlore.dev>
References: <33948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33948/commits/514f67e3a89d2dc98aba1761f75210a649f2cf6c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/4/clang/default.nix | 3 +++
 pkgs/development/compilers/llvm/5/clang/default.nix | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
index 81819f72c417..f9d1e5261523 100644
--- a/pkgs/development/compilers/llvm/4/clang/default.nix
+++ b/pkgs/development/compilers/llvm/4/clang/default.nix
@@ -37,6 +37,9 @@ let
 
     patches = [ ./purity.patch ];
 
+    # XXX: TODO: This should be removed on next rebuild
+    postBuild = "";
+
     postPatch = ''
       sed -i -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/Tools.cpp
       sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp
diff --git a/pkgs/development/compilers/llvm/5/clang/default.nix b/pkgs/development/compilers/llvm/5/clang/default.nix
index fdcfbfc3f3ed..749074ef53ac 100644
--- a/pkgs/development/compilers/llvm/5/clang/default.nix
+++ b/pkgs/development/compilers/llvm/5/clang/default.nix
@@ -37,6 +37,9 @@ let
 
     patches = [ ./purity.patch ];
 
+    # XXX: TODO: This should be removed on next rebuild
+    postBuild = "";
+
     postPatch = ''
       sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' \
              -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
