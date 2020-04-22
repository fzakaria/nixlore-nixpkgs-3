From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: python3Packages.bokeh: 1.4.0 -> 2.0.1
Date: Wed, 22 Apr 2020 21:39:13 +0000
Message-ID: <85758.rc413351778@nixpkgs.nixlore.dev>
In-Reply-To: <85758.patch.2a0e14237cc5@nixpkgs.nixlore.dev>
References: <85758@nixpkgs.nixlore.dev> <85758.patch.2a0e14237cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85758#discussion_r413351778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
> @@ -55,13 +95,14 @@ buildPythonPackage rec {
> [...]
>    ]
>    ++ lib.optionals ( isPy27 ) [
>      futures
>    ];
>  
>    checkPhase = ''
> -    ${python.interpreter} -m unittest discover -s bokeh/tests
> +    pytest tests

i see you declared `disabledTests` did you mean to use `pytestCheckHook`?
