From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Fri, 17 Feb 2017 10:53:35 +0000
Message-ID: <22890.rc101732854@nixpkgs.nixlore.dev>
In-Reply-To: <22890.patch.38771badd3bd@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev> <22890.patch.38771badd3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#discussion_r101732854
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -75,6 +75,12 @@ let
>      isUnfree (lib.lists.toList attrs.meta.license) &&
>      !allowUnfreePredicate attrs;
>  
> +  allowInsecurePredicate = x: builtins.elem x.name (config.permittedInsecurePackages or []);

Note that for `allowUnfreePredicate` the whole point is to allow user to define a more complicated policy (allow all `flashplayer` but nothing else). It is not described in the error message to avoid confusing users, though.

So I would prefer the same approach here:

```
  allowInsecurePredicate = x: ((config.allowInsecurePredicate or y: false) x) ||
    (builtins.elem x.name (config.permittedInsecurePackages or []));
```
