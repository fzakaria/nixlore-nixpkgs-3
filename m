From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: init easywatch and staticjinja
Date: Fri, 21 Dec 2018 18:57:19 +0000
Message-ID: <52637.rc243664569@nixpkgs.nixlore.dev>
In-Reply-To: <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
References: <52637@nixpkgs.nixlore.dev> <52637.patch.7f950224a6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52637#discussion_r243664569
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "staticjinja";
> +  version = "0.3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1mxv7yy35657mfxx9xhbzihh10m5lb29fmscfh9q455zd4ikr032";
> +  };
> +

There is a test on github https://github.com/Ceasar/staticjinja/blob/master/test_staticjinja.py
but it's not in the pypi tarball.

Not too extensive so I don't think it matters.

So we need `doCheck = false;` here as well.
