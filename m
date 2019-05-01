From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lua*Packages improvements
Date: Wed, 01 May 2019 10:00:22 +0000
Message-ID: <60614.rc280038193@nixpkgs.nixlore.dev>
In-Reply-To: <60614.rc280037395@nixpkgs.nixlore.dev>
References: <60614@nixpkgs.nixlore.dev> <60614.rc280037395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60614#discussion_r280038193
X-GitHub-Login: vcunat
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

Not by itself.  Someone has to set the variables in the wrapper.  Maybe I misunderstand you?
