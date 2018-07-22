From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 22 Jul 2018 18:59:39 +0000
Message-ID: <43795.c406888727@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406888727
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Binary-reproducible builds

I was interested in whether the produced binaries are byte-reproducible across builds.

Wth a miniscule modification to build non-parallelly because GHC current isn't deterministic when building in parallel:
```
      dhall = appendConfigureFlag super.dhall "--ghc-option=-j1";
```
Using Nix's `--check` functionality that tests that:
```
$ NIX_PATH=nixpkgs=https://github.com/nh2/nixpkgs/archive/50677e46.tar.gz nix-build survey/default.nix -A haskellPackages.dhall
/nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1

$ nix-store --realise --check $(NIX_PATH=nixpkgs=https://github.com/nh2/nixpkgs/archive/50677e46.tar.gz nix-instantiate survey/default.nix -A haskellPackages.dhall) -K
...
note: keeping build directory '/tmp/nix-build-dhall-1.15.1.drv-1'
error: derivation '/nix/store/005xjwn36wy3lv04rs0bqazr70hmkpjd-dhall-1.15.1.drv' may not be deterministic: output '/nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1' differs from '/nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1.check'
```
CC @Gabriel439

### Nondeterministic `.hi` files but ...

`diff -u <(/nix/store/hfi080vzqqzfip6bd6x4cxc2jgj56xn3-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/hfi080vzqqzfip6bd6x4cxc2jgj56xn3-ghc-8.4.3/lib/ghc-8.4.3 --show-iface /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1/ghc-8.4.3/dhall-1.15.1/Dhall/Main.dyn_hi) <(/nix/store/hfi080vzqqzfip6bd6x4cxc2jgj56xn3-ghc-8.4.3/lib/ghc-8.4.3/bin/ghc -B/nix/store/hfi080vzqqzfip6bd6x4cxc2jgj56xn3-ghc-8.4.3/lib/ghc-8.4.3 --show-iface /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1.check/ghc-8.4.3/dhall-1.15.1/Dhall/Main.dyn_hi)`
```diff
--- /proc/self/fd/11	2018-07-22 20:49:24.335131983 +0200
+++ /proc/self/fd/13	2018-07-22 20:49:24.335131983 +0200
@@ -5,7 +5,7 @@
 Way: Wanted [],
      got    [d, y, n]
 interface Dhall.Main 8043
-  interface hash: 0a05064b054e655b52f1017487829234
+  interface hash: c1f16b2ba4b2cfc8a9e78ef9bd952e61
   ABI hash: 415f06e049531325866e9ad64e625758
   export-list hash: 11282f31ed241c062825f667c7342544
   orphan hash: ced52be674fb2cac8ebaf6fe6391f669
@@ -223,7 +223,7 @@
   TypeError df38e2333b1a033fa152979879d95590
   X e963e1c8e00353569b8d10b0b8014dd8
   typeOf 3ada20aba4eb03cf4e83458e9e74865e
-import  -/  Paths_dhall f274db0756d0d9c06011b6b2909c416a
+import  -/  Paths_dhall 1840d1baae0db0a2a6b8788056d462a6
   exports: 1dc0dfdfd07302caa8953ea30539b0b6
   version 0911ed4004691170ff7c1c42f11d0fb7
 import  -/  GHC.Classes 122abfcd7450c6c11602933c9ca5f80d
```
So there's a little bit of work to do to ensure that this one `Paths_dhall` import is reproducible across builds.

The other bit (`interface hash`) actually depends on that and will be right automatically as soon as we fix `Paths_dhall`.

### Deterministic binaries!

Despite the `.hi` files being minimally different, the final binary is byte-identical:
```
% sha256sum /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1/bin/dhall /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1.check/bin/dhall
970dc00e0711a89c8c52c889e62743e084625ce66476300a6ad83a8f08ee6827  /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1/bin/dhall
970dc00e0711a89c8c52c889e62743e084625ce66476300a6ad83a8f08ee6827  /nix/store/69879zd79xxfm0p04fkvz1sdk5rjkda3-dhall-1.15.1.check/bin/dhall
```
Note here I built only `dhall` repeatedly , not all of its dependencies; that would be another task with more chance for things being different. Maybe somebody else can try that!
