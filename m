From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 16 Dec 2026 15:39:06 +0000
Message-ID: <548689.rc4948602082@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r4948602082
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,341 @@
> [...]
> +              '';
> +              apply = lib.unique;
> +            };
> +            ip = {
> +              enable = lib.mkOption {
> +                type = lib.types.nullOr lib.types.bool;
> +                default = !cfg.settings.static-source.enable;
> +                defaultText = lib.literalExpression "!config.services.geoclue2.static-source.enable";

```suggestion
                defaultText = lib.literalExpression "!config.services.geoclue2.settings.static-source.enable";
```
There are other instances too.
