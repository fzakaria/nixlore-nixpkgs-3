From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: fix ecdsa support
Date: Sat, 12 Jan 2019 22:44:23 +0000
Message-ID: <53842.rc247328383@nixpkgs.nixlore.dev>
In-Reply-To: <53842.patch.15c629334d8f@nixpkgs.nixlore.dev>
References: <53842@nixpkgs.nixlore.dev> <53842.patch.15c629334d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53842#discussion_r247328383
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/powerdns/default.nix b/pkgs/servers/dns/powerdns/default.nix
> @@ -15,12 +15,7 @@ stdenv.mkDerivation rec {
> [...]
>      boost mysql57.connector-c postgresql lua openldap sqlite protobuf geoip
> -    libyamlcpp libsodium curl opendbx unixODBC botan2
> -  ];
> -
> -  patches = [
> -    # checksum type not found, maybe a dependency is to old?
> -    ./skip-sha384-test.patch
> +    libyamlcpp libsodium curl opendbx unixODBC botan2 libressl

@ajs124 does this explicitly need to be `libressl`, or is `openssl` ok too?
