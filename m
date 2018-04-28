From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Sat, 28 Apr 2018 10:44:54 +0000
Message-ID: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let’s say I have a project that consists of two packages:

1. Custom prelude. It depends on `base-noprelude` instead of `base` and provides a `Prelude` module so that it is imported automatically.
2. Library. Depends, again, on `base-noprelude` and my custom prelude package.

([demo](https://github.com/kirelagin/nixpkgs-cusom-prelude))

When I try to build the library package with nix, here is what I get:

~~~
these derivations will be built:
  /nix/store/g9cdimcmbcmd2b5nc7xd420xij5w744k-demo-0.0.0.drv
building '/nix/store/g9cdimcmbcmd2b5nc7xd420xij5w744k-demo-0.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/kwwcbv3kdpq7wr3rqn1fawijqkzbac3s-ghc-8.4.1.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/8f8plqz8n5zgcqryw6xm2rrlpr3z0q49-demo
source root is demo
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/sd/00sk0kcj1vqcxg1ygth7vl6h0000gn/T/nix-build-demo-0.0.0.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /private/var/folders/sd/00sk0kcj1vqcxg1ygth7vl6h0000gn/T/nix-build-demo-0.0.0.drv-0/Main.o )

/nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:1:1: error:
    Ambiguous module name ‘Prelude’:
      it was found in multiple packages: base-4.11.0.0 myprelude-0.0.0
  |
1 | import Distribution.Simple
  | ^
note: keeping build directory '/private/var/folders/sd/00sk0kcj1vqcxg1ygth7vl6h0000gn/T/nix-build-demo-0.0.0.drv-0'
builder for '/nix/store/g9cdimcmbcmd2b5nc7xd420xij5w744k-demo-0.0.0.drv' failed with exit code 1
error: build of '/nix/store/g9cdimcmbcmd2b5nc7xd420xij5w744k-demo-0.0.0.drv' failed
~~~

As far as I understand, the cause is that `Setup.hs` is built with the `--make` flag and with this flag GHC adds `base` to the set of visible packages, but my custom prelude is there as well.

I think one way to solve this is to do away with `coreSetup` and always build a custom environment consisting only of `setupHaskellDepends`. One issue I am aware of here is that `Cabal` does not have `setupHaskellDepends` and will need to be fixed with `addSetupDepends Cabal [ mtl parsec ]`.

(@peti)
(somewhat related: #37254)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39646
