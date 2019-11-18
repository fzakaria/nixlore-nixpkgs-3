From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blist: fix compatibility for python 3.7 19.09 backport
Date: Mon, 18 Nov 2019 06:41:59 +0000
Message-ID: <73603.rc347218732@nixpkgs.nixlore.dev>
In-Reply-To: <73603.patch.1ac7a46b430e@nixpkgs.nixlore.dev>
References: <73603@nixpkgs.nixlore.dev> <73603.patch.1ac7a46b430e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73603#discussion_r347218732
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

can you add comment describing why this is necessary?
