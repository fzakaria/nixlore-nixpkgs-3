From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Tue, 10 Jan 2017 21:21:07 +0000
Message-ID: <16027.rc95459663@nixpkgs.nixlore.dev>
In-Reply-To: <16027.rc95090700@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev> <16027.rc95090700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#discussion_r95459663
X-GitHub-Login: Mic92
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

Because of the usual bitrot end-to-end check summing is handy. Also when downloading from a webserver sometimes stuff like urls break. I had cases where I ended up downloading html instead of the actual data. But if not all sources contain check-sums, it might be ok for now.
