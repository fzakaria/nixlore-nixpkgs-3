From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 18.14.9 -> 18.14.18
Date: Thu, 20 Dec 2018 11:24:23 +0000
Message-ID: <52345.rc243238192@nixpkgs.nixlore.dev>
In-Reply-To: <52345.patch.64d05bbdd2a7@nixpkgs.nixlore.dev>
References: <52345@nixpkgs.nixlore.dev> <52345.patch.64d05bbdd2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52345#discussion_r243238192
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
> 
>    postInstall = ''
>      rm -rf $out/share/clickhouse-test
> +
> +    sed -i -e '/<log>\/var\/log\/clickhouse-server\/clickhouse-server\.log<\/log>/d' \
> +      $out/etc/clickhouse-server/config.xml

you can use `!` to delimite regex-parts to avoid escaping slashes in your paths.
