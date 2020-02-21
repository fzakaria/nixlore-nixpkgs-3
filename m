From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Fri, 21 Feb 2020 14:01:14 +0000
Message-ID: <80528.rc382595700@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc382523919@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc382523919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382595700
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -264,36 +264,51 @@ with super;
> [...]
> -    # is not possible with luarocks and the current luv rockspec
> -    # While at it, remove bundled libuv source entirely to be sure.
> -    # We may wish to drop bundled lua submodules too...
> -    preBuild = ''
> -     sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
> -     rm -rf deps/libuv
> -    '';
> +  luv = pkgs.stdenv.mkDerivation rec {

I agree with @vcunat ; let*s keep the super.luv.override and just modify what is needed. If the problem is to pin a version, you can do that from maintainers/scripts/luarocks-packages.csv
