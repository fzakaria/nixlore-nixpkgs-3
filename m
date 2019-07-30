From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Tue, 30 Jul 2019 21:49:50 +0000
Message-ID: <59179.rc308959126@nixpkgs.nixlore.dev>
In-Reply-To: <59179.rc294088280@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev> <59179.rc294088280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#discussion_r308959126
X-GitHub-Login: JohnAZoidberg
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

If they remove or change this line, sed will not remove it and not issue a warning.
`substituteInPlace` would warn, but it doesn't have an option to delete an entire line.

I think it'll be fine if I implement the test for `jmxPort` like you suggested below.
