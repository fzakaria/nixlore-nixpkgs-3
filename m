From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix purescript_0_10_1 package, fixes #20240
Date: Fri, 18 Nov 2016 18:53:44 +0000
Message-ID: <20452.rc88716356@nixpkgs.nixlore.dev>
In-Reply-To: <20452.patch.6c05e2d7128b@nixpkgs.nixlore.dev>
References: <20452@nixpkgs.nixlore.dev> <20452.patch.6c05e2d7128b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20452#discussion_r88716356
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -589,6 +589,7 @@ self: super: {
>    # Tests attempt to use NPM to install from the network into
>    # /homeless-shelter. Disabled.
>    purescript = dontCheck super.purescript;
> +  purescript_0_10_1 = dontCheck super.purescript_0_10_1;

Looks like `purescript_0_10_1` has already been replaced with `purescript_0_10_2` in `master`:

```
$ nix-env -qaP -A pkgs.haskellPackages '.*purescript.*' -f src/nixpkgs
...
pkgs.haskellPackages.purescript_0_10_2           purescript-0.10.2
pkgs.haskellPackages.purescript                  purescript-0.9.3
...
```
