From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Sun, 18 Feb 2018 08:59:28 +0000
Message-ID: <35083.rc168944125@nixpkgs.nixlore.dev>
In-Reply-To: <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev> <35083.patch.42b1577435a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#discussion_r168944125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5897,6 +5897,23 @@ in {
> [...]
> +    name = "peewee-2.8.8";
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/p/peewee/${name}.tar.gz";
> +      sha256 = "1l99j1pa6ijxd42xdwgl72w8apa34c03ixw2dcmfdkcfrz4s2wj5";
> +    };
> +
> +    # Tries and fails to pull in pytest-mock
> +    doCheck = false;

Then you should add `pytest-mock` to `checkInputs`.
