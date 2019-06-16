From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Sun, 16 Jun 2019 15:03:40 +0000
Message-ID: <59179.rc294088280@nixpkgs.nixlore.dev>
In-Reply-To: <59179.patch.03503121da33@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev> <59179.patch.03503121da33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#discussion_r294088280
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -39,15 +42,42 @@ let
> [...]
>          echo "$cassandraYaml" > "$out/cassandra.yaml"
> -        ln -s "$cassandraEnvPkg" "$out/cassandra-env.sh"
>          ln -s "$cassandraLogbackConfig" "$out/logback.xml"
> +
> +        cp "$cassandraEnvPkg" "$out/cassandra-env.sh"
> +
> +        # Delete default JMX Port, otherwise we can't set it using env variable
> +        sed -i '/JMX_PORT="7199"/d' "$out/cassandra-env.sh"

If the source line ever changes, this will just fail silently?
