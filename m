From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Sun, 06 May 2018 13:41:10 +0000
Message-ID: <39515.rc186290923@nixpkgs.nixlore.dev>
In-Reply-To: <39515.rc184790379@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev> <39515.rc184790379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#discussion_r186290923
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -126,7 +127,8 @@ let
>      trivialBuilders
>      splice
>      allPackages
> -    aliases
> +    (if (config.quickEval or false) then (self: super: {}) else defaultOverrides)

You are interested in drawing the graph of dependencies between various attributes, in order to remove the unused one?

I think this might make sense for the "soon to be removed", in which case this could give a grace period for people to move these to their own overlays.  Maybe `config.enableObsoleteOverrides` would be more explicit.

Otherwise to detect which one can be moved to this list, I suggest to make an overlay which does something like:

```nix
self: super:

super.lib.mapAttrs (n: v: __trace n) super
```

Then evaluate the whole list of packages you are interested in, and pipe the error output into `sort -Ru` which should give you the list of top-level packages / overrrides which are used directly or indirectly.
