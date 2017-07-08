From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 08 Jul 2017 19:26:13 +0000
Message-ID: <27105.rc126288451@nixpkgs.nixlore.dev>
In-Reply-To: <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r126288451
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -20,12 +20,35 @@ in
> [...]
>    options = {
>  
> +    networking.fqdn = lib.mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      example = "foo.example.com";
> +      description = ''
> +        Full qualified domain name, if any.

Fully
