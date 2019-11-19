From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blist: fix compatibility for python 3.7 19.09 backport
Date: Tue, 19 Nov 2019 10:43:55 +0000
Message-ID: <73603.rc347851363@nixpkgs.nixlore.dev>
In-Reply-To: <73603.patch.1ac7a46b430e@nixpkgs.nixlore.dev>
References: <73603@nixpkgs.nixlore.dev> <73603.patch.1ac7a46b430e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73603#discussion_r347851363
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blist/default.nix b/pkgs/development/python-modules/blist/default.nix
> @@ -14,6 +15,14 @@ buildPythonPackage rec {
>      sha256 = "1hqz9pqbwx0czvq9bjdqjqh5bwfksva1is0anfazig81n18c84is";
>    };
>  
> +  patches = [
> +    # python 3.7 compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/DanielStutzbach/blist/pull/78.diff";

these kind of diffs are typically not stable. Please take an actual commit. Otherwise, squash them together and include the patch as a file here.
