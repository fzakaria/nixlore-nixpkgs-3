From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sun, 08 Jan 2017 22:40:00 +0000
Message-ID: <16027.rc95090811@nixpkgs.nixlore.dev>
In-Reply-To: <16027.rc95090700@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev> <16027.rc95090700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#discussion_r95090811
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

Don't know. I'll look into that. (Probably better to unpack to temporary location, to be sure.)

I guess if one or more DBs fail, we mark the service as failed but still allow the passing DBs to be updated. The question is, the DBs that are failing to be updated, should we remove them from /var/lib/geoip-databases ? :-)
