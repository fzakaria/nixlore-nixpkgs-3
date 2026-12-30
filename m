From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 15:19:57 +0000
Message-ID: <595963.rc5099766102@nixpkgs.nixlore.dev>
In-Reply-To: <595963.rc4811660409@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.rc4811660409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r5099766102
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230151957.NHTu8dmdPxzz58-XNKGPz0LXnuczpCueMp_4xksaMak@z>

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -95,6 +95,8 @@ in
>  
>      baseUrl = mkOption {
>        type = types.str;
> +      default = "https://${cfg.virtualHost}";
> +      defaultText = lib.literalExpression ''"https://''${config.services.freshrss.virtualHost}"'';

The defaultText should be removed too. This is what the manual would display for the default, and users could assume that they could leave it unset.
