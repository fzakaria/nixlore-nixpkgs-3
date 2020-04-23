From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: python3Packages.bokeh: 1.4.0 -> 2.0.1
Date: Thu, 23 Apr 2020 06:17:39 +0000
Message-ID: <85758.rc413538348@nixpkgs.nixlore.dev>
In-Reply-To: <85758.rc413351778@nixpkgs.nixlore.dev>
References: <85758@nixpkgs.nixlore.dev> <85758.rc413351778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85758#discussion_r413538348
X-GitHub-Login: FRidh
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

yea I was initially but since I needed to debug more that wasn't helpful
