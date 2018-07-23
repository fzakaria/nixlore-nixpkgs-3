From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37.pkgs.{pycodestyle,pyflakes,flake8,pystemmer}
Date: Mon, 23 Jul 2018 11:00:11 +0000
Message-ID: <44004.rc204360400@nixpkgs.nixlore.dev>
In-Reply-To: <44004.rc204358927@nixpkgs.nixlore.dev>
References: <44004@nixpkgs.nixlore.dev> <44004.rc204358927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44004#discussion_r204360400
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystemmer/default.nix b/pkgs/development/python-modules/pystemmer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "d1ac14eb64978c1697fcfba76e3ac7ebe24357c9428e775390f634648947cb91";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  preBuild = ''
> +    cython src/Stemmer.pyx

That should not be the case.

Their `setup.py` doesn't automatically compile it when cython is present?
