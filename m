From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 16:12:38 +0000
Message-ID: <44086.rc279433469@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r279433469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -18,17 +18,13 @@ let
> [...]
>  {
>    options.services.paperless = {
> -    enable = mkOption {
> -      type = lib.types.bool;
> -      default = false;
> -      description = ''
> -        Enable Paperless.
> +    enable = mkEnableOption ''

`mkEnableOption` does

https://github.com/NixOS/nixpkgs/blob/14ee8fefd7e5cb11d3e429e48a8f1c71f7ff9be9/lib/options.nix#L68

So it's not really right to use it for this.
