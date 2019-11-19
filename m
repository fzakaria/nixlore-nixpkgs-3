From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.blist: fix compatibility for python 3.7
Date: Tue, 19 Nov 2019 10:40:37 +0000
Message-ID: <73602.rc347849787@nixpkgs.nixlore.dev>
In-Reply-To: <73602.patch.dfae1b0fd75b@nixpkgs.nixlore.dev>
References: <73602@nixpkgs.nixlore.dev> <73602.patch.dfae1b0fd75b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73602#discussion_r347849787
X-GitHub-Login: marsam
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

please dont use the pull request url, because it's not stable; for instance they can force push to it, hence changing the hash
```suggestion
      url = "https://github.com/DanielStutzbach/blist/commit/2dc1ec28ed68611fcec9ac1c68070c782d6b4b4e.patch";
```
also, can you add a link to PR in the comment? to keep a reference whether the patch was merged
