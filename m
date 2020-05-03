From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sun, 03 May 2020 09:55:49 +0000
Message-ID: <86488.rc419078691@nixpkgs.nixlore.dev>
In-Reply-To: <86488.rc419025591@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.rc419025591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419078691
X-GitHub-Login: alyssais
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

I definitely like it better in its new home, but maybe it could also be broken up into smaller functions? It’s very big for a single function and feels a bit intimidating to read. Of course, there’s a chance breaking it up could make it worse, but I think as long as the functions were well-named it would be okay. What do you think?
