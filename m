From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 20:22:35 +0000
Message-ID: <66399.rc312635795@nixpkgs.nixlore.dev>
In-Reply-To: <66399.rc312610433@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.rc312610433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312635795
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/metabase.nix b/nixos/modules/services/misc/metabase.nix
> @@ -0,0 +1,117 @@
> [...]
> +				};
> +
> +				keystore = mkOption {
> +          type = types.nullOr types.path;
> +          default = "${dataDir}/metabase.jks";
> +          example = "/etc/secrets/keystore.jks";
> +          description = ''
> +            Java KeyStore file containing the certificates.

Upstream points to https://www.digitalocean.com/community/tutorials/java-keytool-essentials-working-with-java-keystores but I did not want to include it as it's a standard Java Keystore.
