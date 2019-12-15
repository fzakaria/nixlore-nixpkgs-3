From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: reduce closure size of compiled exes by splitting outputs
Date: Sun, 15 Dec 2019 22:37:38 +0000
Message-ID: <75719.rc358011704@nixpkgs.nixlore.dev>
In-Reply-To: <75719.patch.42cc7428bc15@nixpkgs.nixlore.dev>
References: <75719@nixpkgs.nixlore.dev> <75719.patch.42cc7428bc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75719#discussion_r358011704
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -91,39 +93,44 @@ let
>      ];
>  
>      FLAGS = [
> -      "--release"
> +      # "--release"

Is that change intentional? If so, why? :)
