From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Sun, 18 Aug 2019 11:44:50 +0000
Message-ID: <66399.rc314981515@nixpkgs.nixlore.dev>
In-Reply-To: <66399.rc314980120@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.rc314980120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r314981515
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,103 @@
> [...]
> +        };
> +
> +        keystore = mkOption {
> +          type = types.nullOr types.path;
> +          default = "${dataDir}/metabase.jks";
> +          example = "/etc/secrets/keystore.jks";
> +          description = ''
> +            <link xlink:href="https://www.digitalocean.com/community/tutorials/java-keytool-essentials-working-with-java-keystores"/>Java KeyStore</link> file containing the certificates.

Good catch.
