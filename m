From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: use cmake for building.
Date: Wed, 09 Oct 2019 20:20:32 +0000
Message-ID: <70851.rc333213881@nixpkgs.nixlore.dev>
In-Reply-To: <70851.patch.4b4b7fdb4c22@nixpkgs.nixlore.dev>
References: <70851@nixpkgs.nixlore.dev> <70851.patch.4b4b7fdb4c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70851#discussion_r333213881
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -42,25 +40,26 @@ stdenv.mkDerivation rec {
> [...]
> -    export ISPC_HOME=$PWD
> +    export ISPC_HOME=$PWD/bin
>      for target in $testedTargets
>      do
>        echo "Testing target $target"
>        echo "================================"
>        echo
> +      cd ../

you may want to restore the PWD after this checkPhase, or else it puts me into an invalid directory for the install phase
```
installing
install flags: SHELL=/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/bash install
ldconfig: Can't open cache file /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/etc/ld.so.cache
: No such file or directory
 ============================== !!! WARNING !!! ===============================
 Location of LLVM files in your PATH is different than path in LLVM_HOME
 variable (or LLVM_HOME is not set). The most likely this means that you are
 using default LLVM installation on your system, which is very bad sign.
 Note, that ISPC uses LLVM optimizer and is highly dependent on it. We recommend
 using *patched* version of LLVM 3.8. Patches are availible in
 llvm_patches folder. You can build LLVM manually, or run our scripts, which
 will do all the work for you. Do the following:
 1. Create a folder, where LLVM will reside and set LLVM_HOME variable to its
   path.
 2. Set ISPC_HOME variable to your ISPC location (probably current folder).
 3. Run alloy.py tool to checkout and build LLVM:
   alloy.py -b --version=3.8
 4. Add $LLVM_HOME/bin-3.8/bin path to your PATH.
 ==============================================================================
make: *** No rule to make target 'install'.  Stop.
```
