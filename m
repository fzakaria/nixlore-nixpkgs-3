From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpw: point upgrade and minor cleanups
Date: Tue, 19 Feb 2019 01:40:24 +0000
Message-ID: <55105.rc257865524@nixpkgs.nixlore.dev>
In-Reply-To: <55105.rc257757200@nixpkgs.nixlore.dev>
References: <55105@nixpkgs.nixlore.dev> <55105.rc257757200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55105#discussion_r257865524
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mpw/default.nix b/pkgs/tools/security/mpw/default.nix
> @@ -1,38 +1,44 @@
> [...]
> +  sourceRoot = "./source/platform-independent/c/cli";
>  
> -  preConfigure = ''
> -    substituteInPlace CMakeLists.txt --replace curses ncurses
> -    echo ${name} > VERSION
> +  postPatch = ''
> +    rm build
> +    sed -i '5iset(mpw_version ${version})' CMakeLists.txt

I *believe* that was one of the things I tried (I tried many...) before resorting to the ugly ```sed``` hack to get things working.
