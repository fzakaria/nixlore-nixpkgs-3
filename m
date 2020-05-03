From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sun, 03 May 2020 19:08:34 +0000
Message-ID: <86488.rc419145758@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc419025591@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc419025591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419145758
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,259 @@
> [...]
> +            # "root" is allowed to do anything.
> +            permit nopass keepenv root
> +
> +            # extraRules
> +            ${concatStringsSep "\n" (
> +            lists.flatten (
> +              map (
> +                rule:

I've split out the `opts` and `args` stuff in https://github.com/NixOS/nixpkgs/commit/15f5195f492d6118ca6f140dc4e339f874398ecc. They are now `mkOpts` and `mkArgs`, respectively. I didn't want to try and split out the actual `map`ping of `rule.users`/`rule.groups` due to the `let`-bound references.

How'd I do?

(Also: lol my fixups are getting out of hand)

EDIT: I had @adisbladis take a look, and he was satisfied, so I'm marking this as resolved (and unmarking the PR as WIP!)
