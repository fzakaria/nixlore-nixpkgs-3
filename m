From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] jetbrains.editors: 2018.1.x -> 2018.2 (upgrade using the script)
Date: Sun, 29 Jul 2018 11:55:27 +0000
Message-ID: <44118.rc205970805@nixpkgs.nixlore.dev>
In-Reply-To: <44118.rc205970781@nixpkgs.nixlore.dev>
References: <44118@nixpkgs.nixlore.dev> <44118.rc205970781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44118#discussion_r205970805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -29,36 +29,48 @@ let
>          (
>            cd $out/clion-${version}
>            # bundled cmake does not find libc
> -          rm -rf bin/cmake
> -          ln -s ${cmake} bin/cmake
> +          rm -rf bin/cmake/linux
> +          ln -s ${cmake} bin/cmake/linux

Example: https://github.com/NixOS/nixpkgs/commit/ea5787ad5291ee1c131326cb9c9fec03d359edff
