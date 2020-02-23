From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Sun, 23 Feb 2020 19:55:19 +0000
Message-ID: <80893.rc383033434@nixpkgs.nixlore.dev>
In-Reply-To: <80893.patch.424fe9a0d6a0@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev> <80893.patch.424fe9a0d6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#discussion_r383033434
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -27,6 +27,9 @@ buildPythonPackage rec {
>      ++ lib.optionals (!isPy3k) [ pathlib2 contextlib2 configparser ];
>  
>    checkInputs = [ importlib-resources packaging ];
> +  preCheck = ''
> +    rm importlib_metadata/tests/test_main.py
> +  '';

remove
