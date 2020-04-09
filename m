From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 09 Apr 2020 15:15:34 +0000
Message-ID: <79840.rc406279395@nixpkgs.nixlore.dev>
In-Reply-To: <79840.patch.3c551848bed7@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.patch.3c551848bed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r406279395
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -433,6 +441,15 @@ in
> [...]
>      };
> 
> +    reverseProxy = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        In case when running behind a reverse proxy, controls whether headers
> +        like <literal>X-Real-Ip</literal> are accepted.

please rewrite to be more clear about what "accepted" means. Passed through?
