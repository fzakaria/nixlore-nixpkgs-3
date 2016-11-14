From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Mon, 14 Nov 2016 20:26:59 +0000
Message-ID: <20386.rc87885409@nixpkgs.nixlore.dev>
In-Reply-To: <20386.rc87719804@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev> <20386.rc87719804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#discussion_r87885409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13615,6 +13615,8 @@ in
>  
>    lyx = callPackage ../applications/misc/lyx { };
>  
> +  inherit (pythonPackages) magic-wormhole;

`pythonPackages` is a package set that is returned by the function defined in `python-packages.nix`. With this statement you take one or more items (in this case the magic-wormhole derivation) and then add it to the namespace in `all-packages.nix` which indeed makes it possible to install with `nix-env -iA nixpkgs.magic-wormhole`. 

You've now moved the function that returns the `magic-wormhole` derivation, and so we need to call that function to get the derivation.

```
magic-wormhole = callPackage ../tools/misc/magic-wormhole { };
```
