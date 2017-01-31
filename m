From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-exec: patch to compile with nix-0.12pre
Date: Tue, 31 Jan 2017 14:13:03 +0000
Message-ID: <22316.patch.2c8e6b872de7@nixpkgs.nixlore.dev>
In-Reply-To: <22316@nixpkgs.nixlore.dev>
References: <22316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22316/commits/2c8e6b872de7850d96f4ae01904e9d916f94b684
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/nix-exec/default.nix         |  7 +++-
 .../interpreters/nix-exec/nix-0.12.patch      | 33 +++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/nix-exec/nix-0.12.patch

diff --git a/pkgs/development/interpreters/nix-exec/default.nix b/pkgs/development/interpreters/nix-exec/default.nix
index ad585f085db9..4cfb8e852158 100644
--- a/pkgs/development/interpreters/nix-exec/default.nix
+++ b/pkgs/development/interpreters/nix-exec/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, nix, git }: let
+{ stdenv, fetchurl, pkgconfig, nix, git }:
+let
   version = "4.1.5";
 in stdenv.mkDerivation {
   name = "nix-exec-${version}";
@@ -11,6 +12,10 @@ in stdenv.mkDerivation {
 
   buildInputs = [ pkgconfig nix git ];
 
+  patches = [
+    ./nix-0.12.patch
+  ];
+
   meta = {
     description = "Run programs defined in nix expressions";
 
diff --git a/pkgs/development/interpreters/nix-exec/nix-0.12.patch b/pkgs/development/interpreters/nix-exec/nix-0.12.patch
new file mode 100644
index 000000000000..f79e9bced0b6
--- /dev/null
+++ b/pkgs/development/interpreters/nix-exec/nix-0.12.patch
@@ -0,0 +1,33 @@
+diff --git a/src/fetchgit.cc b/src/fetchgit.cc
+index d6dec1e..1e5d287 100644
+--- a/src/fetchgit.cc
++++ b/src/fetchgit.cc
+@@ -78,7 +78,7 @@ extern "C" void fetchgit( nix::EvalState & state
+   auto submodules_iter = args[0]->attrs->find(submodules_sym);
+   auto do_submodules = submodules_iter == args[0]->attrs->end() ?
+     true :
+-    state.forceBool(*submodules_iter->value);
++    state.forceBool(*submodules_iter->value, *submodules_iter->pos);
+ 
+   constexpr char fetchgit_path[] = NIXEXEC_LIBEXEC_DIR "/fetchgit.sh";
+   const char * const argv[] = { fetchgit_path
+@@ -96,15 +96,15 @@ extern "C" void fetchgit( nix::EvalState & state
+     case -1:
+       throw SysError("forking to run fetchgit");
+     case 0:
+-      pipe.readSide.close();
+-      if (dup2(pipe.writeSide, STDOUT_FILENO) == -1)
++      pipe.readSide = -1;
++      if (dup2(pipe.writeSide.get(), STDOUT_FILENO) == -1)
+         err(214, "duping pipe to stdout");
+       /* const-correct, execv doesn't modify it c just has dumb casting rules */
+       execv(fetchgit_path, const_cast<char * const *>(argv));
+       err(212, "executing %s", fetchgit_path);
+   }
+-  pipe.writeSide.close();
+-  auto path = nix::drainFD(pipe.readSide);
++  pipe.writeSide = -1;
++  auto path = nix::drainFD(pipe.readSide.get());
+ 
+   int status;
+   errno = 0;
