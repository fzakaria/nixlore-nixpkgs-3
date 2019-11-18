From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blist: fix compatibility for python 3.7
Date: Mon, 18 Nov 2019 06:30:29 +0000
Message-ID: <73602.rc347216547@nixpkgs.nixlore.dev>
In-Reply-To: <73602.patch.dfae1b0fd75b@nixpkgs.nixlore.dev>
References: <73602@nixpkgs.nixlore.dev> <73602.patch.dfae1b0fd75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73602#discussion_r347216547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blist/default.nix b/pkgs/development/python-modules/blist/default.nix
> @@ -14,6 +15,13 @@ buildPythonPackage rec {
>      sha256 = "1hqz9pqbwx0czvq9bjdqjqh5bwfksva1is0anfazig81n18c84is";
>    };
>  
> +  patches = [
> +    (fetchpatch {

can you add a comment stating what the patch is for?
```suggestion
    # python3.7 compatibility
    (fetchpatch {
```
