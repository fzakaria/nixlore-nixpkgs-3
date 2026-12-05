From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Sat, 05 Dec 2026 15:28:00 +0000
Message-ID: <595963.rc4811685869@nixpkgs.nixlore.dev>
In-Reply-To: <595963.patch.8ab29ca6f057@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.patch.8ab29ca6f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r4811685869
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205152800.T2Ml5HMvz1kxCPekoTQzn8GS15Ml8Nk2WBk5AILXsyw@z>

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

This is only safe when run behind a trusted proxy that sets those headers - if freshrss is directly available, these could be spoofed by the remote user. I recommend making this an option that's off by default,
