From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new top-level package set for headless packages
Date: Wed, 13 Sep 2017 20:31:55 +0000
Message-ID: <29283.rc138730857@nixpkgs.nixlore.dev>
In-Reply-To: <29283.rc138455184@nixpkgs.nixlore.dev>
References: <29283@nixpkgs.nixlore.dev> <29283.rc138455184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29283#discussion_r138730857
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -355,6 +355,10 @@ with pkgs;
>  
>    iconConvTools = callPackage ../build-support/icon-conv-tools {};
>  
> +  ### OVERLAYS (n.b.: don't add to these without consulting the community; they can be expensive)
> +
> +  headless-overlay = import ./headless.nix;
> +  headless = lib.lowPrioSet (recurseIntoAttrs (import path { overlays = [ headless-overlay ]; }));

@copumpkin elaborating and improving on what I said on IRC.

1. There should be a canonical location to import all such overlays (and maybe other non-pkg-set-depending expressions). That way something like `(import <nixpkgs/pkgs/overlays>).fooBar` works and is cheap.

2. We can, for discoverability, make that (i.e `pkgs/overlays/default.nix` or whatever ends up being) accessible from `import <nixpkgs> {}`. `pkgs/top-level/default.nix` is between `pkgs/top-level/impure.nix` and `pkgs/top-level/stage.nix` as you and I both like, and indeed would be a good spot to splice it in.
