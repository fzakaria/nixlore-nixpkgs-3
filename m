From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Tue, 15 Dec 2026 13:46:10 +0000
Message-ID: <601126.rc4930388241@nixpkgs.nixlore.dev>
In-Reply-To: <601126.patch.645db70b9195@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev> <601126.patch.645db70b9195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126#discussion_r4930388241
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215134610.lTpdswQnSg7qZ9ehLWvLWXMiMlgOrjcvxh_cl8kuS6M@z>

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -165,6 +166,66 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
> +      postgresqlStartCommands = "${oldServer}/bin/pg_ctl start";
> +      postgresqlTestSetupPost = ''
> +        psql -v ON_ERROR_STOP=1 <<'SQL'
> +          CREATE EXTENSION postgis VERSION '${bundled.version}';
> +          CREATE EXTENSION address_standardizer VERSION '${bundled.version}';
> +          CREATE EXTENSION address_standardizer_data_us VERSION '${bundled.version}';
> +          ${lib.optionalString withTiger "CREATE EXTENSION postgis_tiger_geocoder VERSION '${bundled.version}' CASCADE;"}
> +          INSERT INTO us_lex (seq, word, stdword, token, is_custom) VALUES (1, 'NIXRD', 'ROAD', 2, true);

maybe we can leave a comment there explaining why we do that? The fact this allows to make the test reproducible without depending on upstream change ? (If I understood correctly).
