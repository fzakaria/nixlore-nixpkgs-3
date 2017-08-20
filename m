From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 4.0.1 -> 5.0.0rc2
Date: Sun, 20 Aug 2017 01:53:32 +0000
Message-ID: <28410.c323558155@nixpkgs.nixlore.dev>
In-Reply-To: <28410@nixpkgs.nixlore.dev>
References: <28410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28410#issuecomment-323558155
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright here's where I'm at:

 * I created this PR against c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f which is what `nixos-version` reports for me. I'm confused about that because llvm is at 4.0.0 there: https://github.com/NixOS/nixpkgs/blob/c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f/pkgs/development/compilers/llvm/4/default.nix#L5 however 4.0.1 is the one that gets installed if I do, e.g. `nix-shell -p llvm_4`
 * I updated this PR with the correct hashes and some other fixes.
 * I tried getting a diff of changes from c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f to master and applying those to this PR, but there were many conflicts and I gave up. I think this work should be done by hand instead of with diff/patch. Or a better strategy would be to diff 4/5 and manually apply these changes to master.
 * I tried `nix-build -A llvmPackages` in the changes based on c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f and ran into this problem:
```
[ 62%] Python script building LLDB Python wrapper
ERROR:root:swig failed with error code 1: stdout=, stderr=/tmp/nix-build-lldb-5.0.0rc2.drv-0/lldb-5.0.0rc2.src/scripts/lldb.swig:53: Error: CPP #error "Swig versions 3.0.9 and 3.0.10 are incompatible with lldb.". Use the -cpperraswarn option to continue swig processing.

ERROR:root:command line:
/nix/store/51bv29hki7y8jpb13iqdnlw52vgni3r8-swig-3.0.10/bin/swig -c++ -shadow -python -threads -I/tmp/nix-build-lldb-5.0.0rc2.drv-0/lldb-5.0.0rc2.src/include -I. -D__STDC_LIMIT_MACROS -D__STDC_CONSTANT_MACROS -outdir /tmp/nix-build-lldb-5.0.0rc2.drv-0/lldb-5.0.0rc2.src/build/scripts -o /tmp/nix-build-lldb-5.0.0rc2.drv-0/lldb-5.0.0rc2.src/build/scripts/LLDBWrapPython.cpp /tmp/nix-build-lldb-5.0.0rc2.drv-0/lldb-5.0.0rc2.src/scripts/lldb.swig
make[2]: *** [scripts/CMakeFiles/swig_wrapper.dir/build.make:136: scripts/LLDBWrapPython.cpp] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: scripts/CMakeFiles/swig_wrapper.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
```
 * I tried the following file with `NIX_PATH=nixpkgs=/home/andy/dev/nixpkgs nix-shell ~/env/zig-llvm5.nix` (nixpkgs with this PR based on c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f) and all [zig](http://ziglang.org/) tests passed:
```nix
with import <nixpkgs> {}; {
  tmpAoeu = stdenv.mkDerivation {
    name = "tmpAoeu";

    hardeningDisable = [ "all" ];
    buildInputs = [
      cmake
      llvmPackages_5.clang-unwrapped
      llvm_5
      lld
    ];
  };
}
```
