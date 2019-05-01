From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua*Packages improvements
Date: Wed, 01 May 2019 09:54:46 +0000
Message-ID: <60614.rc280037395@nixpkgs.nixlore.dev>
In-Reply-To: <60614.patch.110fb944f11f@nixpkgs.nixlore.dev>
References: <60614@nixpkgs.nixlore.dev> <60614.patch.110fb944f11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60614#discussion_r280037395
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -75,26 +75,24 @@ unwrapped = stdenv.mkDerivation rec {
> [...]
>    ''
> -    mkdir -p "$out/sbin" "$out/share"
> -    makeWrapper '${unwrapped}/sbin/kresd' "$out"/sbin/kresd \
> -      --set LUA_PATH  '${concatStringsSep ";" (map getLuaPath  luaPkgs)}' \
> -      --set LUA_CPATH '${concatStringsSep ";" (map getLuaCPath luaPkgs)}'
> +    mkdir -p "$out"/{bin,share}
> +    makeWrapper '${unwrapped}/bin/kresd' "$out"/bin/kresd \
> +      --set LUA_PATH  "$LUA_PATH" \

can't you remove this instead ?
