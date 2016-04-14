From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Thu, 14 Apr 2016 04:20:18 +0000
Message-ID: <10874.c209754709@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-209754709
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (propogated)(native)buildInputs (modulo case) can all be deprecated, instead there can be just deps and propagatedDeps.

This is similar to bjornfor's approach (https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135317816). It sounds fine to me; I suggest discussing it there so it can get consensus. This issue is not about nativeDrv or crossDrv or anything like that (although stdenvCross is slightly relevant).

> get a set of native pkgs configured to build for the current target, without setting up a cross-compiling stdenv / cross-compiled pkg set.

My idea is that bootstrapping and cross-compiling are very similar. There's no way to build "native" packages without a bootstrap compiler, and similarly there's no way to build cross-packages without a cross-compiler. With the right design, they can be passed around using the same code, so that "native" builds are cross-builds where the host/target are the same and the host tools are the bootstrap tools.

> build  - host   - target

Target is a GCC-ism; clang always builds with all targets available. And GCC can be built and run twice (and actually is in the nixpkgs bootstrap); there is no need to support the "Canadian Cross", only one level of build/host or host/target distinction is needed.

In my proposal it is bootSystem attribute / normal system attribute, I guess you could keep bikeshedding this.

> chaining cross-compiles

This could be jury-rigged if needed by providing a "builtSystem" attribute in the package set such that it could be used for "bootSystem", so you would do

```
let pkgsFun = system: bootSystem: import all-packages.nix { inherit system bootSystem; };
in pkgsFun "arm" (pkgsFun "x86" initialBootSystem).builtSystem
```

But nixpkgs would not need to support more than one level of cross-compilation at a time.

> I don't know what bootStdenv is

It's a parameter used in most of the stdenv's to build gcc and other base tools; the final stdenv consists of tools built with bootStdenv=stage4, and similarly stage4 was built with bootStdenv=stage3, down to the bootstrap tarball which has a null bootStdenv.

> what is the relationship between system and platform

platform is an attribute set with a few gcc build options (fpu, cpu, etc.) and some kernel config.
system is a string like "x86-linux", it's passed through to mkDerivation to ensure that Hydra uses the right system to compile each derivation.
crossSystem is the interesting attribute set, it contains a "libc" attribute which actually does something and then some other mostly-unused things like a second platform attribute set.

> We probably want to break backwards compatibility here (change meaning)

I consider "backwards-compatibility" to mean that nixpkgs / nixos configurations don't need to change, and I think that is the case here. platform / system / crossSystem are internal to nixpkgs.
