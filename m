From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Fri, 21 Feb 2020 11:05:31 +0000
Message-ID: <80528.rc382523919@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382523919
X-GitHub-Login: vcunat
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

This (almost) ignores the auto-generated/updated `luv`, so **if** going that way, we should at least remove the automatic version from `maintainers/scripts/luarocks-packages.csv` and `pkgs/development/lua-modules/generated-packages.nix`

EDIT: well... I see it uses name and version from the auto-expression but not source hash, but that still seems a combination that would be error-prone to maintain.
