From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sat, 24 Jul 2021 23:07:56 +0000
Message-ID: <61575.c886121711@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-886121711
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unrelated, I just [wanted to know](https://discourse.nixos.org/t/how-to-show-the-effect-of-toggling-configuration-value-in-overlay-using-nix-repl/14256) how I can inspect an overlay expression further. Trying to toggle something as `enableIntegerSimple` was only meant as an example. Sorry for the fuzz.

EDIT: Just found out that `drvAttrs` is the correct end to do what I wanted. Means using my first `repl` expression copied below for comprehension I would say `nixpkgs.haskell.compiler.ghc8104.drvAttrs` to see i. e. `enableIntegerSimple = false` applied (output/derivation then `INTEGER_LIBRARY = integer-gmp\n`) vs. `enableIntegerSimple = true` (output `INTEGER_LIBRARY = integer-simple\n`)

*tl;dr* If I had `enableIntegerSimple = false` this ghc8104 derivation would be built:
```console
nix-repl> nixpkgs.haskell.compiler.ghc8104.drvAttrs
{ NIX_HARDENING_ENABLE = [ ... ]; __ignoreNulls = true; args = [ ... ]; buildInputs = [ ... ]; builder = "/nix/store/b45zavallnsvqwjs9wg9xw167jcs0935-bash-4.4-p23/bin/bash"; checkTarget = "test"; configureFlags = [ ... ]; configurePlatforms = [ ... ]; depsBuildBuild = [ ... ]; depsBuildBuildPropagated = [ ... ]; depsBuildTarget = [ ... ]; depsBuildTargetPropagated = [ ... ]; depsHostHost = [ ... ]; depsHostHostPropagated = [ ... ]; depsTargetTarget = [ ... ]; depsTargetTargetPropagated = [ ... ]; doCheck = false; doInstallCheck = false; dontAddExtraLibs = true; enableParallelBuilding = true; enableParallelChecking = true; hardeningDisable = [ ... ]; name = "ghc-8.10.4"; nativeBuildInputs = [ ... ]; outputs = [ ... ]; patches = [ ... ]; postInstall = "# Install the bash completion file.\ninstall -D -m 444 utils/completion/ghc.bash $out/share/bash-completion/completions/ghc\n\n# Patch scripts to include \"readelf\" and \"cat\" in $PATH.\nfor i in \"$out/bin/\"*; do\n  test ! -h $i || continue\n  egrep --quiet '^#!' <(head -n 1 $i) || continue\n  sed -i -e '2i export PATH=\"$PATH:/nix/store/7sjz9m88abiqqg9h6cvk7cg0va9p0ylv-binutils-wrapper-2.35.1/bin:/nix/store/nvlnl2swxmk50x25mzn71rhc0gzpylfr-coreutils-8.32/bin\"' $i\ndone\n"; postPatch = "patchShebangs ."; preConfigure = "for env in $(env | grep '^TARGET_' | sed -E 's|\\+?=.*||'); do\n  export \"${env#TARGET_}=${!env}\"\ndone\n# GHC is a bit confused on its cross terminology, as these would normally be\n# the *host* tools.\nexport CC=\"/nix/store/q65l6lvzgbrv64p5iib8jvpj5zc2mans-gcc-wrapper-10.3.0/bin/cc\"\nexport CXX=\"/nix/store/q65l6lvzgbrv64p5iib8jvpj5zc2mans-gcc-wrapper-10.3.0/bin/cxx\"\n# Use gold to work around https://sourceware.org/bugzilla/show_bug.cgi?id=16177\nexport LD=\"/nix/store/7sjz9m88abiqqg9h6cvk7cg0va9p0ylv-binutils-wrapper-2.35.1/bin/ld.gold\"\nexport AS=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/as\"\nexport AR=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/ar\"\nexport NM=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/nm\"\nexport RANLIB=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/ranlib\"\nexport READELF=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/readelf\"\nexport STRIP=\"/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1/bin/strip\"\n\necho -n \"BuildFlavour = \nifneq \\\"\\$(BuildFlavour)\\\" \\\"\\\"\ninclude mk/flavours/\\$(BuildFlavour).mk\nendif\nBUILD_SPHINX_HTML = YES\nBUILD_SPHINX_PDF = NO\nHADDOCK_DOCS = YES\nDYNAMIC_GHC_PROGRAMS = NO\nINTEGER_LIBRARY = integer-gmp\nGhcLibHcOpts += -fPIC\nGhcRtsHcOpts += -fPIC\n\" > mk/build.mk\nsed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure\nexport NIX_LDFLAGS+=\" -rpath $out/lib/ghc-8.10.4\"\n echo \"GhcLibHcOpts += -fPIC -fexternal-dynamic-refs\" >> mk/build.mk echo \"GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs\" >> mk/build.mk "; propagatedBuildInputs = [ ... ]; propagatedNativeBuildInputs = [ ... ]; src = «derivation /nix/store/8mgwalbpvq335zmshw5dikykha53cw7m-ghc-8.10.4-src.tar.xz.drv»; stdenv = «derivation /nix/store/42xskgypv940ynixcg88kz6inwl1r20z-stdenv-linux.drv»; strictDeps = true; stripDebugFlags = [ ... ]; system = "x86_64-linux"; userHook = null; version = "8.10.4"; }
```
>
>
> @rnhmjoj maybe you can help with this
> When I'm putting the overlay expression in a nix repl (with toggled `enableIntegerSimple = false;`)
>
> EDIT correct expression now:
>
> ```nix
> nix-repl> nixpkgs = import <nixpkgs> { overlays = [ (self: super: { haskell = self.lib.recursiveUpdate super.haskell { compiler.ghc8104 = (super.haskell.compiler.ghc8104.override { enableRelocatedStaticLibs = true; enableIntegerSimple = false; enableShared = false; }).overrideAttrs (old: { preConfigure = '' ${old.preConfigure or ""} echo "GhcLibHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk echo "GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk ''; }); }; }) ]; }
> ```
>
> was only to understand what is going on there.
> This is just what `nixpkgs.haskell.compiler.ghc8104.override.__functionArgs` showed me
>
> ```nix
> nix-repl> nixpkgs.haskell.compiler.ghc8104.override.__functionArgs
> { autoconf = false; automake = false; bash = false; bootPkgs = false; buildLlvmPackages = false; coreutils = false; disableLargeAddressSpace = true; enableDocs = true; enableHaddockProgram = true; enableIntegerSimple = true; enableProfiledLibs = true; enableRelocatedStaticLibs = true; enableShared = true; enableTerminfo = true; fetchpatch = false; fetchurl = false; ghcFlavour = true; gmp = false; lib = false; libffi = true; libiconv = true; llvmPackages = false; m4 = false; ncurses = false; perl = false; pkgsBuildTarget = false; python3 = false; sphinx = false; stdenv = false; targetPackages = false; useLLVM = true; }
> ```
>
> Is there a better handle to see `enableIntegerSimple = false;` applied as it would in the derivation ?
