From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost170: Fix cmake files
Date: Fri, 22 Nov 2019 22:30:28 +0000
Message-ID: <73940.rc349820541@nixpkgs.nixlore.dev>
In-Reply-To: <73940.rc349819705@nixpkgs.nixlore.dev>
References: <73940@nixpkgs.nixlore.dev> <73940.rc349819705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73940#discussion_r349820541
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -71,6 +71,8 @@ let
>      "link=${link}"
>      "-sEXPAT_INCLUDE=${expat.dev}/include"
>      "-sEXPAT_LIBPATH=${expat.out}/lib"
> +  ] ++ optionals (versionAtLeast version "1.70") [

I was considering this, because I feared some mass rebuild, which turns out isn't an issue. I think it's more explicit and it doesn't rely on an implementation detail of the build system that might change.
