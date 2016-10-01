From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Don't set argv[0]
Date: Sat, 01 Oct 2016 18:40:30 +0000
Message-ID: <19140.rc81455774@nixpkgs.nixlore.dev>
In-Reply-To: <19140.patch.24f2e0161d68@nixpkgs.nixlore.dev>
References: <19140@nixpkgs.nixlore.dev> <19140.patch.24f2e0161d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19140#discussion_r81455774
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -114,6 +114,7 @@ let
>        wrapProgram $out/bin/factorio                                \
>          --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
>          --run "$out/share/factorio/update-config.sh"               \
> +        --argv0 "" \

add e.g. `# HACK this prevents crashes when mods != []`
