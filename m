From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Sun, 18 Aug 2019 11:07:08 +0000
Message-ID: <66399.rc314980120@nixpkgs.nixlore.dev>
In-Reply-To: <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.patch.69089e990ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r314980120
X-GitHub-Login: aanderse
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

> ~/n/n/d/manual> nix-shell -p gnumake --run make
nix-build ../../release.nix \
        --attr manualGeneratedSources.x86_64-linux \
        --out-link ./generated
these derivations will be built:
  /nix/store/lxy26hkslkvw4smdmala9xy8nhhip2a6-options-db.xml.drv
  /nix/store/c1bfqi2ki7fw6xgihdb8vzvz0wbkam3z-generated-docbook.drv
building '/nix/store/lxy26hkslkvw4smdmala9xy8nhhip2a6-options-db.xml
.drv'...
intermediate.xml:29764: parser error : Opening and ending tag mismat
ch: para line 29764 and link
rials/java-keytool-essentials-working-with-java-keystores"/>Java Key
Store</link>
