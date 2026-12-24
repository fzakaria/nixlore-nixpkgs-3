From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Thu, 24 Dec 2026 11:02:55 +0000
Message-ID: <600487.rc5045417423@nixpkgs.nixlore.dev>
In-Reply-To: <600487.rc5045407045@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.rc5045407045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r5045417423
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,81 @@ let
> [...]
> +        if lib.hasAttr rename.name settings.global then
> +          {
> +            settings = lib.recursiveUpdate settings (
> +              (lib.setAttrByPath ([ "global" ] ++ rename.value) settings.global.${rename.name})
> +              // {
> +                global.${rename.name} = null;
> +              }
> +            );

The formatting in the suggestion looks scuffed, but that's what nixfmt wants.
