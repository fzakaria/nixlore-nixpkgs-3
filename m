From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nltk: 3.2.5 -> 3.4
Date: Thu, 11 Apr 2019 07:11:47 +0000
Message-ID: <59204.rc274286034@nixpkgs.nixlore.dev>
In-Reply-To: <59204.rc273977444@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev> <59204.rc273977444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204#discussion_r274286034
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,15 +1,16 @@
> [...]
> +    url = "mirror://pypi/n/nltk/nltk-${version}.zip";
> +    sha256 = "286f6797204ffdb52525a1d21ec0a221ec68b8e3fa4f2d25f412ac8e63c70e8d";
>    };
>  
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [ singledispatch six ];
>  
>    disabled = pythonOlder "2.7" || pythonOlder "3.4" && (pythonAtLeast "3.0");

Partly true. We need to patch `setup.py` to remove this dependency for python3.4+ package
https://github.com/nltk/nltk/blob/3.4/setup.py#L98
