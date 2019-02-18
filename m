From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpw: point upgrade and minor cleanups
Date: Mon, 18 Feb 2019 16:17:56 +0000
Message-ID: <55105.rc257757200@nixpkgs.nixlore.dev>
In-Reply-To: <55105.patch.31e4f1dbf6ea@nixpkgs.nixlore.dev>
References: <55105@nixpkgs.nixlore.dev> <55105.patch.31e4f1dbf6ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55105#discussion_r257757200
X-GitHub-Login: lheckemann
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

Any reason not to do this via a cmake flag (`cmakeFlags = ["-Dmpw_version=${version}"]`)?
