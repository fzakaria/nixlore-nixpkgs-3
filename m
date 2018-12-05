From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 05 Dec 2018 21:44:26 +0000
Message-ID: <48803.rc239249180@nixpkgs.nixlore.dev>
In-Reply-To: <48803.rc239016814@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.rc239016814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r239249180
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -22,16 +22,18 @@
> [...]
>  , # Allow a configuration attribute set to be passed in as an argument.
>    config ? {}
>  
>  , # List of overlays layers used to extend Nixpkgs.
>    overlays ? []
>  
> +, # List of overlays to apply to target packages only.
> +  crossOverlays ? []

@matthewbauer so that's the `host` or `run` `CC`, right? So why not `hostOverlays` or `runOverlays`? I'd say "cross" is a property of the entire package set: was it cross-compiled? yes or no, boolean. When describing which architecture some variable applies to, it should be `build` or `host`/`run`, because that is precise.

Now I might be entirely wrong about this, but this, `crossOverlays`, seems very similar to the way in which I accidentally wrote `pkgs.extend` to be [a bit broken](https://github.com/NixOS/nixpkgs/commit/889a5c35127e4e6b2c722611dcaa9c802337446b#commitcomment-31560635).

I'm trying to do something at the edge of my understanding of Nixpkgs internals here on a limited time budget. My initial goal was to achieve greater consistency, mainly between the Nixpkgs function and NixOS, so that it will be as simple as possible to understand the interface and work with it. I hope that a new-ish perspective is useful; if not, I should focus on other things.
