From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] jetbrains.editors: 2018.1.x -> 2018.2 (upgrade using the script)
Date: Sun, 29 Jul 2018 11:54:32 +0000
Message-ID: <44118.rc205970781@nixpkgs.nixlore.dev>
In-Reply-To: <44118.patch.35e6e9282c7a@nixpkgs.nixlore.dev>
References: <44118@nixpkgs.nixlore.dev> <44118.patch.35e6e9282c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44118#discussion_r205970781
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

Looks good to. I wonder if we should switch to `autoPatchelfHook` to avoid breakages in future updates.
