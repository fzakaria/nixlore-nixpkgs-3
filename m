From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 14:26:27 +0000
Message-ID: <53163.rc244748585@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244725461@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244725461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244748585
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/default.nix b/pkgs/games/openra-mods/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${rpath}" \
> +      --set TERM xterm
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/lib/openra-${mod.name}/launch-game.sh $out/bin/openra-${mod.name} \
> +      --run "cd $out/lib/openra-${mod.name}"
> +
> +    cp -r ${engine.src.name}/{${concatStringsSep "," [

I based it on https://build.opensuse.org/package/view_file/home:fusion809/openra-ura/PKGBUILD?expand=1, but it in turn is based on what is installed by the engine. Maybe I can leverage the Makefile that does the installation https://github.com/OpenRA/OpenRA/blob/bleed/Makefile to not having to have a hardcoded list anymore.
