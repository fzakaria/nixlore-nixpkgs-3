From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oauth2_proxy: refactor service
Date: Tue, 17 Apr 2018 12:02:15 +0000
Message-ID: <39002.rc182047199@nixpkgs.nixlore.dev>
In-Reply-To: <39002.patch.048c991eb034@nixpkgs.nixlore.dev>
References: <39002@nixpkgs.nixlore.dev> <39002.patch.048c991eb034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39002#discussion_r182047199
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -494,10 +506,43 @@ in
> [...]
>  
> +    setXauthrequest = mkOption {
> +      type = types.nullOr types.bool;
> +      default = null;
> +      description = ''
> +        Set X-Auth-Request-User and X-Auth-Request-Email response headers (useful in Nginx auth_request mode).
> +      '';
> +    };

Document the fact that `null` means not passing the option to the binary in order to let it use the upstream default.
