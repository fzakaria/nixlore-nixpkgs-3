From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Mon, 24 Feb 2020 00:30:03 +0000
Message-ID: <80893.rc383055281@nixpkgs.nixlore.dev>
In-Reply-To: <80893.rc383055144@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev> <80893.rc383055144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#discussion_r383055281
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -27,6 +27,11 @@ buildPythonPackage rec {
>      ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];
>  
>    checkInputs = [ importlib-resources packaging ];
> +  preCheck = ''
> +    # removing test_main.py - it requires 'pyflakefs'
> +    # and adding `pyflakefs` to `checkInputs` causes infinite recursion.

makes sense, thx. addressed and pushed already.
