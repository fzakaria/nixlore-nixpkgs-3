From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Fri, 04 Aug 2017 14:39:41 +0000
Message-ID: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
During the last two [community of practice](https://www.meetup.com/Munich-NixOS-Meetup/events/242120700/) meetups of the Munich NixOS group, @lo1tuma, me & @globin analyzed the state of the union of cross-compilation for `x86_64-linux` binaries on a darwin host machine. The main driver behind the analysis is to use cross-compilation with `dockerTools.buildImage`.

**Management summary:**
- It is currently not yet possible to cross-compile binaries for the target platform `x86_64-linux` on a `x86_64-darwin` host platform.
- The main issue is that cross compilation depends on a host libc and in particular on darwin's `Libsystem` headers and dylibs modulo rpath-modifications with any nix-store dependencies.
- We explored three approaches:
    - Used `darwin.xcode` as codified in nixpkgs. Currently not possible due to nix issue [#619](https://github.com/NixOS/nix/pull/619).
    - Used `darwin.usr-include` is missing dylibs.
    - Extracted the Libsystem boostrap stage from `stdenv.darwin` into an additional package `darwin.libsystem-inpure`. Results in a mass rebuild if we add this to the buildInputs of `cc-wrapper`. More testing needs to finalize this approach.

**Solution proposals in order of favor:**
- Extract `Libsystem` from `stdenv.darwin` as an additional package for `gccCrossStageStatic`.
- Merge fix for [#619](https://github.com/NixOS/nix/pull/619) and use the older MacOSX SDK 10.9's Libsystem.

**Further improvements for cross-compilation:**
- More precise documentation of the crossSystem attribute set, e.g. libc is a disturbing field name because it is used for the libc of the host and not of the target system.
- Provide documentation or example code on how to automate all the `isXXXX`-fields in the crossSystem attribute set.

### Steps to reproduce
1. Define `crossSystem` for your nix-build's `default.nix`:
```nix
let
  targetSystem = rec {
    config = "x86_64-linux-gnu";
    arch = "x86_64";
    withTLS = true;
    libc = "libSystem"; # This is the libc of your hostsystem
    platform = (with buildPkgs.lib.systems.platforms; pc64 // { kernelMajor = "2.6"; });
    openssl.system = "linux-generic64";
    isDarwin = false;
    isWindows = false;
    isCygwin = false;
    isLinux = true;
  };

  buildPkgs = import ../nixpkgs {};

  targetPkgs = import ../nixpkgs {
    crossSystem = targetSystem;
  };
in
targetPkgs.hello
```
2. Building your package, follows the dependency graph inside `stdenv.cross`:
```
[BuildPackages]                            [TargetPackages] 
stdenv.cross ----> gccCrossStageFinal ---> hello
                   |
                   |
                   |
                   ---> libcCross ---> gccCrossStageStatic --> crossSystem.libc e.g. Libsystem
```
### Example code for Libsystem
```nix
{stdenv
, localSystem
, bootstrapFiles ? let
  fetch = { file, sha256, executable ? true }: import <nix/fetchurl.nix> {
    url = "http://tarballs.nixos.org/stdenv-darwin/x86_64/c4effbe806be9a0a3727fdbbc9a5e28149347532/${file}";
    inherit (localSystem) system;
    inherit sha256 executable;
  }; in {
    sh      = fetch { file = "sh";    sha256 = "1b9r3dksj907bpxp589yhc4217cas73vni8sng4r57f04ydjcinr"; };
    bzip2   = fetch { file = "bzip2"; sha256 = "1wm28jgap4cbr8hf4ambg6h9flr2b4mcbh7fw20i0l51v6n8igky"; };
    mkdir   = fetch { file = "mkdir"; sha256 = "0jc32mzx2whhx2xh70grvvgz4jj26118p9yxmhjqcysagc0k7y66"; };
    cpio    = fetch { file = "cpio";  sha256 = "0x5dcczkzn0g8yb4pah449jmgy3nmpzrqy4s480grcx05b6v6hkp"; };
    tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "0ifdc8bwxdhmpbhx2vd3lwjg71gqm6pi5mfm0fkcsbqavl8hd8hz"; executable = false; };
  }
}:

let
  inherit (localSystem) system;

    libSystemProfile = ''
    (import "${../../../stdenv/darwin/standard-sandbox.sb}")
  '';

  binShClosure = ''
    (allow file-read* (literal "/usr/lib/libncurses.5.4.dylib"))
  '';

  bootstrapTools = derivation rec {
    inherit system;

    name    = "bootstrap-tools";
    builder = bootstrapFiles.sh; # Not a filename! Attribute 'sh' on bootstrapFiles
    args    = [ ../../../stdenv/darwin/unpack-bootstrap-tools.sh ];

    inherit (bootstrapFiles) mkdir bzip2 cpio tarball;

    __sandboxProfile = binShClosure + libSystemProfile;
  };

in stdenv.mkDerivation {
  name = "libsystem-impure";

  buildCommand = ''
    mkdir -p $out
    ln -s ${bootstrapTools}/lib $out/lib
    ln -s ${bootstrapTools}/include-Libsystem $out/include
  '';
}
```
and use in `all-packages.nix`:
```nix
libsystem-impure = callPackage ../os-specific/darwin/libsystem-impure {
      localSystem = buildPlatform;
} ;
```
replace all `darwin.xcode` occurrences with `darwin.libsystem-impure` in `all-packages.nix`.

## Technical details

* System: `macOS 10.12.6`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `17.09pre-git`
* Sandboxing enabled: -

cc @Ericson2314 & @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27934
