From: "joshainglis" <joshainglis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Tue, 15 Dec 2026 11:29:01 +0000
Message-ID: <601126.rc4928627725@nixpkgs.nixlore.dev>
In-Reply-To: <601126.rc4926963075@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev> <601126.rc4926963075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126#discussion_r4928627725
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215112901.0ZJH7tOwVQNjmZP1hS5C6AnhtMN_TH48W3od_Krmgys@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -19,6 +19,12 @@
>    It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
>    See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
> 
> +- `postgresqlPackages.postgis` has been updated from 3.6.4 to [3.7.0](https://postgis.net/2026/10/PostGIS-3.7.0/).
> +  PostGIS no longer bundles `address_standardizer`, `address_standardizer_data_us` or `postgis_tiger_geocoder`.

Thanks for reviewing! I've removed the topology change from the release notes and packaged `address_standardizer` (including `address_standardizer_data_us`) and `postgis_tiger_geocoder` separately.

I also found that the standalone address standardizer was missing upgrade paths from the bundled versions, so I've added those and regression tests covering upgrades from PostGIS 3.6.4.

Everything passed locally across PostgreSQL 15–19, with TIGER limited to 16+ as required by upstream. I've updated the release notes accordingly.

Assisted-by: OpenAI Codex (GPT-6)
