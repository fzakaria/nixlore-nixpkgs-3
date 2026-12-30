From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 16:17:38 +0000
Message-ID: <595963.rc5100340014@nixpkgs.nixlore.dev>
In-Reply-To: <595963.rc4811660409@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.rc4811660409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r5100340014
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -95,6 +95,8 @@ in
>  
>      baseUrl = mkOption {
>        type = types.str;
> +      default = "https://${cfg.virtualHost}";
> +      defaultText = lib.literalExpression ''"https://''${config.services.freshrss.virtualHost}"'';

Fully removed the default and defaultText values by dropping the commit that originally added them.
