From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cytoolz: fix build
Date: Tue, 11 Dec 2018 14:52:16 +0000
Message-ID: <51663.rc240641295@nixpkgs.nixlore.dev>
In-Reply-To: <51663.rc240012838@nixpkgs.nixlore.dev>
References: <51663@nixpkgs.nixlore.dev> <51663.rc240012838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51663#discussion_r240641295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
> @@ -16,6 +17,15 @@ buildPythonPackage rec {
>      sha256 = "84cc06fa40aa310f2df79dd440fc5f84c3e20f01f9f7783fc9c38d0a11ba00e5";
>    };
>  
> +  patches = [
> +    # temporal fix for a test failure: https://github.com/pytoolz/cytoolz/issues/122
> +    (fetchpatch {
> +      name = "py37.patch";
> +      url = "https://salsa.debian.org/python-team/modules/python-cytoolz/raw/master/debian/patches/py37.patch";

You should also change the URL in the commit messsage.
And a minor nitpick: some people prefer using quotes-free URLs given this is a thing in Nix.
