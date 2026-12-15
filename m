From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Tue, 15 Dec 2026 09:24:22 +0000
Message-ID: <601126.rc4926953426@nixpkgs.nixlore.dev>
In-Reply-To: <601126.patch.af3c2afc8412@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev> <601126.patch.af3c2afc8412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126#discussion_r4926953426
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215092422.pvuQ-yp42UJyfoCWBLKEKOdjY-9w7ID3sTZo5wghjpQ@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -19,6 +19,12 @@
>    It drops the configuration wizard, renames the per-second hook `on-<cycle>-running` to `on-<cycle>-tick`, and changes the JSON-RPC wire, so a running server must be restarted after upgrading.
>    See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
> 
> +- `postgresqlPackages.postgis` has been updated from 3.6.4 to [3.7.0](https://postgis.net/2026/10/PostGIS-3.7.0/).
> +  PostGIS no longer bundles `address_standardizer`, `address_standardizer_data_us` or `postgis_tiger_geocoder`.
> +  If your databases use these extensions, install them separately before upgrading.
> +  Topology building functions now treat a tolerance of `0` as zero.

Not sure this topology function change belongs to nixos release note. It's not a system-related issue.
