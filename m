From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sh: fix tests on Python 3.7
Date: Fri, 21 Dec 2018 20:29:19 +0000
Message-ID: <52607.rc243685268@nixpkgs.nixlore.dev>
In-Reply-To: <52607.patch.d08254f7ffc7@nixpkgs.nixlore.dev>
References: <52607@nixpkgs.nixlore.dev> <52607.patch.d08254f7ffc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52607#discussion_r243685268
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sh/default.nix b/pkgs/development/python-modules/sh/default.nix
> @@ -9,10 +9,15 @@ buildPythonPackage rec {
>      sha256 = "1z2hx357xp3v4cv44xmqp7lli3frndqpyfmpbxf7n76h7s1zaaxm";
>    };
>  
> -  checkInputs = [ coverage ];
> +  postPatch = ''
> +    sed -i 's#/usr/bin/env python#${python.interpreter}#' test.py

`patchShebangs test.py` would do the the same.
