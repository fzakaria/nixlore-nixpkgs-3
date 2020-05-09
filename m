From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Sat, 09 May 2020 18:13:45 +0000
Message-ID: <83350.c626215294@nixpkgs.nixlore.dev>
In-Reply-To: <83350@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#issuecomment-626215294
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the lldb installed by nix picks up the python3 from the path.
I disagree. I get different results for the system-python and lldb-python (because I didn't rebuild my system in a while):
```
[nix-shell:~]$ python3
Python 3.7.6 (default, Dec 18 2019, 19:23:55) 
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys;sys.version
'3.7.6 (default, Dec 18 2019, 19:23:55) \n[GCC 9.2.0]'
>>> 
[nix-shell:~]$ lldb 
(lldb) script 
Python Interactive Interpreter. To exit, type 'quit()', 'exit()' or Ctrl-D.
>>> import sys;sys.version
'3.7.7 (default, Mar 10 2020, 06:34:06) \n[GCC 9.3.0]'
>>> ^D
now exiting InteractiveConsole...
(lldb) ^D
```
You can try out this [commit,](https://github.com/DieGoldeneEnte/nixpkgs/tree/lldb_python) it should set the python path explicitly during building, in case it finds a different version fist.
```
From ee3ccc14b51179b5a21218d5e2c31a0dec78e99c Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Holger=20W=C3=BCnsche?= <holger.o.wuensche@t-online.de>
Date: Sat, 9 May 2020 19:59:12 +0200
Subject: [PATCH] lldb_10: explicitly fixed python path

lldb might pick wrong python during installation. This chage explicitly
tells lldb which path to use. LLDB_RELOCATABLE_PYTHON set to its default
value.
---
 pkgs/development/compilers/llvm/10/lldb.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/10/lldb.nix b/pkgs/development/compilers/llvm/10/lldb.nix
index 90716f67f83..9e8a7006c28 100644
--- a/pkgs/development/compilers/llvm/10/lldb.nix
+++ b/pkgs/development/compilers/llvm/10/lldb.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (rec {
     "-DLLDB_CODESIGN_IDENTITY=" # codesigning makes nondeterministic
     "-DClang_DIR=${clang-unwrapped}/lib/cmake"
     "-DLLVM_EXTERNAL_LIT=${lit}/bin/lit"
+    "-DPYTHON_HOME=${python3}"
+    "-DLLDB_RELOCATABLE_PYTHON=0"
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     "-DLLDB_USE_SYSTEM_DEBUGSERVER=ON"
   ] ++ stdenv.lib.optionals enableManpages [
-- 
2.25.1
```
