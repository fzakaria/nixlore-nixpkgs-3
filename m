From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/freshrss: add Apache and OIDC support
Date: Sat, 05 Dec 2026 15:23:42 +0000
Message-ID: <595963.rc4811660409@nixpkgs.nixlore.dev>
In-Reply-To: <595963.patch.d3b6731dcc93@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.patch.d3b6731dcc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r4811660409
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205152342.6UFVHgSLTC0heslBkqUclG1KokVcW9ukVvWVVkQySV4@z>

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -95,6 +95,8 @@ in
>  
>      baseUrl = mkOption {
>        type = types.str;
> +      default = "https://${cfg.virtualHost}";
> +      defaultText = lib.literalExpression ''"https://''${config.services.freshrss.virtualHost}"'';

Previously evaluation would fail with baseUrl unset, with this eval without baseUrl would work and be an unexpected https://freshrss value.

I think leaving it unset is reasonable since it likely needs explicit configurations for many user's networks.
