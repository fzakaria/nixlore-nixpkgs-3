From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.h11: fixing build
Date: Fri, 13 Sep 2019 06:11:54 +0000
Message-ID: <68617.rc324047417@nixpkgs.nixlore.dev>
In-Reply-To: <68617.patch.97982cdad8a1@nixpkgs.nixlore.dev>
References: <68617@nixpkgs.nixlore.dev> <68617.patch.97982cdad8a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68617#discussion_r324047417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
> @@ -11,6 +11,16 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # This fixes a broken test case in 0.9.0 with newer versions of pytest,
> +    # when this package version is bumped to >0.9.0 it can likely be dropped.
> +    # https://github.com/python-hyper/h11/issues/86
> +    ( fetchpatch {
> +      url = "https://github.com/python-hyper/h11/commit/cc0c63ed9b67f4ee71f087406008be3443712f6c.patch";
> +      sha256 = "05ff4fp89xl62ip16w7f4dcw0grvkwyq5d8wzlknsahbxy5f7a8h";

i got different hash
```suggestion
      sha256 = "1s3ipf9s41m1lksws3xv3j133q7jnjdqvmgk4sfnm8q7li2dww39";
```
