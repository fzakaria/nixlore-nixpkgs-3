From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 06:53:35 +0000
Message-ID: <66346.rc312349601@nixpkgs.nixlore.dev>
In-Reply-To: <66346.rc312349217@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.rc312349217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r312349601
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -21,30 +21,30 @@ in
>        enable = mkEnableOption "Charybdis IRC daemon";
>  
>        config = mkOption {
> -        type = types.string;
> +        type = types.str;

but I'm not sure the service supports multiple elements in config.
