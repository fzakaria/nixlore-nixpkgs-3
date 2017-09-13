From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new top-level package set for headless packages
Date: Wed, 13 Sep 2017 09:25:21 +0000
Message-ID: <29283.rc138568149@nixpkgs.nixlore.dev>
In-Reply-To: <29283.rc138455184@nixpkgs.nixlore.dev>
References: <29283@nixpkgs.nixlore.dev> <29283.rc138455184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29283#discussion_r138568149
X-GitHub-Login: FRidh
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

```
lib.lowPrioSet (recurseIntoAttrs
```
Won't this be confusing for users of `nix-env`? Attribute names will be different but package names identical. Perhaps its better to remove `recurseIntoAttrs`?
