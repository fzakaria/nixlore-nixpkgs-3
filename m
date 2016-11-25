From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: Include system cups libraries
Date: Fri, 25 Nov 2016 00:14:34 +0000
Message-ID: <20352.rc89553366@nixpkgs.nixlore.dev>
In-Reply-To: <20352.rc89553305@nixpkgs.nixlore.dev>
References: <20352@nixpkgs.nixlore.dev> <20352.rc89553305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20352#discussion_r89553366
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -31,6 +31,10 @@ let
>        mv System/* .
>        rmdir System
>  
> +      pushd lib
> +      ln -s -L /usr/lib/libcups*.dylib .

The problem is that our SDK is too old to build current `cups`. We could probably identify an older version that works, but I worry about causing confusion with `nixpkgs.cups` that is the current release.
