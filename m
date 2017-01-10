From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Tue, 10 Jan 2017 16:34:00 +0000
Message-ID: <16027.rc95402588@nixpkgs.nixlore.dev>
In-Reply-To: <16027.rc95090700@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev> <16027.rc95090700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#discussion_r95402588
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoip-databases.nix b/nixos/modules/services/misc/geoip-databases.nix
> @@ -0,0 +1,179 @@
> [...]
> +    unpackDatabases()
> +    {
> +        (ret=0; cd "${cfg.databaseDir}" &&
> +            for db in ${lib.concatStringsSep " " cfg.databases}; do
> +                cf=$(basename "$db")
> +                case "$cf" in
> +                    *.gz)
> +                        cmd_out=$("${pkgs.gzip}/bin/gzip" --decompress --force "$cf" 2>&1)

> A plus would be to verify md5sums provided by maxmind.

Turns out that not all DBs have associated MD5 URL. So I dropped implementing that. (We download over HTTPS, what can go wrong?)
