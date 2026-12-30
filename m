From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 04:54:59 +0000
Message-ID: <595963.rc5094452376@nixpkgs.nixlore.dev>
In-Reply-To: <595963.rc4811685869@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.rc4811685869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r5094452376
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230045459.81QM0OEWCmDGeYlWFRaOmzIdwAcM8j8DISRUvXVlPRQ@z>

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -306,6 +339,71 @@ in
> [...]
> +            OIDCClientID "${cfg.oidc.clientId}"
> +            OIDCClientSecret "exec:${pkgs.coreutils}/bin/cat /run/credentials/httpd.service/freshrss-oidc-client-secret"
> +            OIDCCryptoPassphrase "exec:${pkgs.coreutils}/bin/cat /run/credentials/httpd.service/freshrss-oidc-crypto"
> +            OIDCRedirectURI /i/oidc/
> +            OIDCDefaultURL /i/
> +            OIDCRemoteUserClaim preferred_username
> +            OIDCScope "openid profile"
> +            OIDCXForwardedHeaders X-Forwarded-Host X-Forwarded-Proto

Made configurable and disabled by default.
