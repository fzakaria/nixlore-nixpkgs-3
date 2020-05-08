From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: add patch fixing cross-compilation
Date: Fri, 08 May 2020 14:33:15 +0000
Message-ID: <86645.rc422178216@nixpkgs.nixlore.dev>
In-Reply-To: <86645.patch.b920bf3d618c@nixpkgs.nixlore.dev>
References: <86645@nixpkgs.nixlore.dev> <86645.patch.b920bf3d618c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86645#discussion_r422178216
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "14iv8iwyvfznyifhkqz1bjh24dvb03gmpjn8v3fs6h734l93vvw5";
>    };
>  
> +  patches = [
> +    # cross compiling fix
> +    # https://github.com/brgl/libgpiod/pull/45
> +    ./0001-Drop-AC_FUNC_MALLOC-and-_REALLOC-and-check-for-them-.patch

Would this fix the problem maybe as well? https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/nilfs-utils/default.nix#L40
