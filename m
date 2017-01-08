From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sun, 08 Jan 2017 22:35:43 +0000
Message-ID: <16027.rc95090700@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#discussion_r95090700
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

Does the decompressor replace the databases in-place? If yes, they should probably unpack to a temporary location first and the result is only moved back on success to avoid broken geoip databases or applications seeing intermediate results.
