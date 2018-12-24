From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 24 Dec 2018 13:40:08 +0000
Message-ID: <44086.rc243829358@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc242615715@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc242615715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r243829358
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +      setupEnv = ''
> +        source ${paperlessPkg}/share/paperless/setup-env.sh
> +        ${setupEnvVars}
> +        ${optionalString (dataDir != null) ''
> +          mkdir -p "$PAPERLESS_CONSUMPTION_DIR" \
> +                   "$PAPERLESS_MEDIADIR" \
> +                   "$PAPERLESS_STATICDIR" \
> +                   "$PAPERLESS_DBDIR"

Done.
