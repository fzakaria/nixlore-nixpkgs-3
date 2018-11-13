From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Tue, 13 Nov 2018 12:32:32 +0000
Message-ID: <50301.c438249996@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438249996
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This is where NixOS gets its Nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix#L58), unless `config.nixpkgs.pkgs` is set. That's the code path for how everyone has been building NixOS, although that [can change](https://github.com/NixOS/nixpkgs/pull/32422) (but probably hasn't) since about a month ago. So that doesn't seem to be something we can change.

I've had another look at the actual tests that would break if we set `config.nixpkgs.pkgs`. We seem to have the following situations:
1. `config.nixpkgs.config.packageOverrides`. These can be replaced by `overlays` since #49256.
2. `config.nixpkgs.localSystem`. This is needs to be taken from `pkgs` anyway. See #49765.
3. `config.nixpkgs.allowUnfree` and `config.nixpkgs.allowUnfreePredicate`. I'm not sure whether doing this on `hydra.nixos.org` is even ok with policy. This only applies to `quake3.nix` and `virtualbox.nix`. 

(1) and (2) can be fixed easily. (3) is a bit trickier. What I'd like to do is make sure that `config.nixpkgs.config` is not set when `config.nixpkgs.pkgs` is set, by means of `assertions`. This will break the (3) tests, but only when invoked via Nixpkgs instead of via NixOS, so that seems ok to me. I don't suppose hydra will build `somepkgs.tests` through Nixpkgs, but only builds the tests when building NixOS. Is that correct? If not, we can make an exception for quake3 and virtualbox.

Regarding the implementation, we can:

a. Make `meta.tests` return only paths to tests. This puts the burden on the users, which solves the 'leaky abstraction' by removing the leakiness. Doesn't seem necessary anymore, but is an option.
b. Make `meta.tests` use [`pkgs.nixosTest`](https://github.com/NixOS/nixpkgs/pull/47684). This should reduce some duplication. If `meta.tests` requirements turn out to differ from user-side `nixosTest` requirements, we should duplicate the function such that `meta.tests` uses the new variation.
c. Make `meta.tests` set `config.nixpkgs.pkgs` by itself, right away, not using `pkgs.nixosTest`.

I'm in favor of (b).

-----

### Appendix: `grep 'nixpkgs\.'` in `nixos/tests`

```
ceph.nix:      nixpkgs.config.packageOverrides = super: {
common/letsencrypt/common.nix:  nixpkgs.overlays = lib.singleton (self: super: {
containers-imperative.nix:          inherit (config.nixpkgs.localSystem) system;
hocker-fetchdocker/machine.nix:{ nixpkgs.config.packageOverrides = pkgs': {
quake3.nix:      nixpkgs.config.packageOverrides = overrides;
quake3.nix:      nixpkgs.config.allowUnfreePredicate = unfreePredicate;
quake3.nix:          nixpkgs.config.packageOverrides = overrides;
quake3.nix:          nixpkgs.config.allowUnfreePredicate = unfreePredicate;
radicale.nix:        nixpkgs.overlays = [
subversion.nix:          nixpkgs.config.packageOverrides = overrides;
subversion.nix:          nixpkgs.config.packageOverrides = overrides;
virtualbox.nix:      nixpkgs.config.allowUnfree = useExtensionPack;
```
