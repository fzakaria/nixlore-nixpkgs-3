From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new top-level package set for headless packages
Date: Wed, 13 Sep 2017 18:44:38 +0000
Message-ID: <29283.rc138705968@nixpkgs.nixlore.dev>
In-Reply-To: <29283.rc138455184@nixpkgs.nixlore.dev>
References: <29283@nixpkgs.nixlore.dev> <29283.rc138455184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29283#discussion_r138705968
X-GitHub-Login: copumpkin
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

But then usability is shot, right? I have someone on twitter saying "oh awesome, I can use headless packages? How do I just switch to using those?" I want it to be easy to get headless packages that you don't have to compile by hand.

I also don't see (outside of some notional "purity" argument) a fundamental reason to leave it out of all-packages. If our entry-point weren't all-packages.nix, in an ideal world, I wouldn't put it there, but that's how everyone gets into nixpkgs nowadays and I don't want it to be painful to get things like this, just because it isn't strictly a "package". There's so much crap in all-packages.nix today and drawing the line here without a pleasant alternative feels very theoretical at the cost of usability.
