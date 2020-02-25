From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Tue, 25 Feb 2020 07:00:51 +0000
Message-ID: <80528.rc383690271@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc382523919@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc382523919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r383690271
X-GitHub-Login: doronbehar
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

I've reached the conclusion that removing it from the auto generated set is a good idea - because otherwise, even if `super.luv.version` is updated from the maintainers' script, we'll continue to fetch the old sources and use _them_, because they will always be in hydra's cache because of the `sha256`.

Pushed a fix. @teto please run another Darwin build by @GrahamcOfBorg just to make sure :).
