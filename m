From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stripPrefix logic in nixpkgs/nixos/doc/manual/default.nix doesn't properly handle symlinks in NIX_PATH
Date: Sat, 04 Jan 2014 19:36:37 +0000
Message-ID: <1459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1459
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Symptom**:

`nixops deploy -d trivial` fails in `nixops.deployment.Deployment.build_config()` when the `optionsDocBook` derivation fails with:

> ...
>
> `The manual appears to depend on the location of Nixpkgs,
> which is bad...`
>
> builder for `/nix/store/7phvz9f70m9qaqgjgxbl7d69i3b59ahm-options-db.xml.drv' failed with exit code 1

**Cause**

The problem described above is the result of a dysfunctional interaction between the `stripPrefix` logic in [`<nixpkgs/nixos/doc/manual/default.nix>`](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/default.nix) and my NIX_PATH setting which, (perhaps mistakenly?), contains symlinks like so:
```
$ echo $NIX_PATH
nixpkgs=/home/mstone/nix/nixpkgs:nixos=/home/mstone/nix/nixpkgs/nixos

$ readlink /home/mstone/nix/nixpkgs
/home/mstone/.nix-defexpr/channels/nixpkgs/

$ readlink /home/mstone/.nix-defexpr/channels/nixpkgs
/nix/store/vqxg394mlmv0kqf138ssssgm724x4vnm-nixpkgs-14.02pre37525.d76654a/nixpkgs
```
**Workaround**

I am able to work-around the problem by resolving the symlinks in NIX_PATH like so:
```
env NIX_PATH=nixpkgs=/nix/store/vqxg394mlmv0kqf138ssssgm724x4vnm-nixpkgs-14.02pre37525.d76654a/nixpkgs:nixos=/nix/store/vqxg394mlmv0kqf138ssssgm724x4vnm-nixpkgs-14.02pre37525.d76654a/nixpkgs/nixos nixops deploy -d trivial
```
**Possible Fixes**

Some changes that would have helped me include:
1. If paths in NIX_PATH must not be symlinks (or symlinks to symlinks, etc.), then perhaps the right fix is to update the Nix manual to indicate this fact (and maybe to add some asserts to Nix or to Nixpkgs)?
2. Alternately, if symlinks-in-NIX_PATH are supposed to be well-supported, then perhaps the right fix is to update the NixOS Manual's nix package expression, perhaps to canonicalize paths before stripping or perhaps to use a `stripPath` function that is symlink-aware?
3. Alternately, if symlinks-in-NIX_PATH are "mostly" supported but just not by the NixOS Manual, then perhaps the easiest thing to do is to adjust the text of the error-message printed by the `optionsDocBook` attribute to suggest changing NIX_PATH?

(Unfortunately, I don't think I sufficiently experienced with the Nix/NixOS/NixOps community to know which of these or other changes would be best to try to implement...)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1459
