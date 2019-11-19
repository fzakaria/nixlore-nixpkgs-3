From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blist: fix compatibility for python 3.7
Date: Tue, 19 Nov 2019 15:35:54 +0000
Message-ID: <73602.rc347997022@nixpkgs.nixlore.dev>
In-Reply-To: <73602.rc347849787@nixpkgs.nixlore.dev>
References: <73602@nixpkgs.nixlore.dev> <73602.rc347849787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73602#discussion_r347997022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blist/default.nix b/pkgs/development/python-modules/blist/default.nix
> @@ -14,6 +15,15 @@ buildPythonPackage rec {
>      sha256 = "1hqz9pqbwx0czvq9bjdqjqh5bwfksva1is0anfazig81n18c84is";
>    };
>  
> +
> +  patches = [
> +    # python 3.7 compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/DanielStutzbach/blist/pull/78.diff";

seconded
