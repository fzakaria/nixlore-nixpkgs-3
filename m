From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.16.1 -> 19.6.2.11
Date: Sat, 25 May 2019 11:19:46 +0000
Message-ID: <61988.rc287559747@nixpkgs.nixlore.dev>
In-Reply-To: <61988.patch.efcaed45ce4e@nixpkgs.nixlore.dev>
References: <61988@nixpkgs.nixlore.dev> <61988.patch.efcaed45ce4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61988#discussion_r287559747
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -29,13 +29,6 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/yandex/ClickHouse/commit/afbcdf2f00a04e747c5279414cf4691f29bb5cc2.patch";
> -      sha256 = "17y891q0dp179w3jv32h74pbfwyzgnz4dxxwv73vzdwvys4i8c8z";
> -    })
> -  ];
> -
>    postPatch = ''
>      patchShebangs copy_headers.sh

This line has to be updated to `patchShebangs dbms/programs/clang/copy_headers.sh`.
