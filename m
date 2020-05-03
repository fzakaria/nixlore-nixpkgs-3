From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sun, 03 May 2020 00:20:58 +0000
Message-ID: <86488.rc419025591@nixpkgs.nixlore.dev>
In-Reply-To: <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r419025591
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

This is a very big thing to have inside a string interpolation. I think it should be moved to a let binding at the top of the file.
