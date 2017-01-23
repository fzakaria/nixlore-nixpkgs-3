From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Mon, 23 Jan 2017 15:42:27 +0000
Message-ID: <21999.rc97344938@nixpkgs.nixlore.dev>
In-Reply-To: <21999.rc97234612@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev> <21999.rc97234612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#discussion_r97344938
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
> @@ -0,0 +1,145 @@
> [...]
> +      example = { eth = "127.0.0.1:5353"; };
> +      default = {};
> +      description = ''
> +        DNS zones to be forwarded to other servers.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {

I might be biased (as a DNS resolver dev for day-job), but "validate" seems a better default value.
