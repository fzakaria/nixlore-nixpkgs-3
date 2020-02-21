From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Fri, 21 Feb 2020 17:08:56 +0000
Message-ID: <80528.rc382700736@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc382523919@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc382523919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382700736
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

@teto my original motivation was not choosing a specific version, but the builder used to build the derivation. I wanted the regular builder to be used - so it'll detect the project as a cmake project and build it that way. Is there a way to do that out of `super.luv.override`?

As for the `src` attribute changed, the reason was that the `.src.rock` file doesn't unpack nicely as does the GitHub tarball, _with the standard buildier_. Also, I got the suspicion that some files are missing from the `src.rock` in comparison to the Github tarball and these files are needed for a Cmake build.
