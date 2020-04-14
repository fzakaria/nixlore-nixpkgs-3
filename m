From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not build stack projects that depend on hpack projects
Date: Tue, 14 Apr 2020 13:10:29 +0000
Message-ID: <84820.c613433226@nixpkgs.nixlore.dev>
In-Reply-To: <84820@nixpkgs.nixlore.dev>
References: <84820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84820#issuecomment-613433226
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp

> i'd love to but I have no idea how.

In general, you'd be editing the following file:

https://github.com/NixOS/nixpkgs/blob/29016450abebf5a1b7c423d977cbdf0b26d1597e/pkgs/development/haskell-modules/configuration-common.nix

Basically, you'd want to override the `hpack` dependency of `stack` so that it uses a different version of `hpack`.

Here's the existing modifications to the `stack` derivation:

https://github.com/NixOS/nixpkgs/blob/29016450abebf5a1b7c423d977cbdf0b26d1597e/pkgs/development/haskell-modules/configuration-common.nix#L1071-L1098

You can see that `pantry` is being overridden to a different version.  You'd have to do something exactly like that, but for `hpack`.

You can find what versions of `hpack `are available with nix repl.

Checkout the `nixpkgs` repo and run `nix repl`:
```console
$ cd /some/path/to/nixpkgs
$ nix repl ./.
nix-repl> haskellPackages.hpack<TAB>
haskellPackages.hpack          haskellPackages.hpack-convert  haskellPackages.hpack-dhall
nix-repl> haskellPackages.hpack.version
"0.33.0"
```
Looks like there isn't any version of hpack other than 0.33.0.

You'll have to add something to this list, so that a new `hpack` derivation is generated:

https://github.com/NixOS/nixpkgs/blob/29016450abebf5a1b7c423d977cbdf0b26d1597e/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2353

See the following post for how this works:

https://discourse.nixos.org/t/haskellpackages-stm-containers-fails-to-build/5416/4

----------------------------------------------

If you can't or don't want to figure out how to fix this, I recommend posting on the nixos discourse about this.  There are lots of Haskell Nix users that like to help with stuff like this, but not everyone follows the issues here on GitHub.

_edit_: Oh, and there is the following post that talks about a couple different ways to figure out how Haskell stuff works here in nixpkgs:

https://discourse.nixos.org/t/call-to-action-for-updating-haskell-packages-after-bump-to-lts-15/6071
