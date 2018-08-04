From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 10:37:32 +0000
Message-ID: <44446.rc207705676@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.f0aa5654eeb4@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.f0aa5654eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207705676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotsuite/default.nix b/pkgs/development/python-modules/robotsuite/default.nix
> @@ -10,7 +15,13 @@ buildPythonPackage rec {
>    };
>  
>    buildInputs = [ unittest2 ];
> -  propagatedBuildInputs = [ robotframework lxml ];
> +  propagatedBuildInputs = [ robotframework lxml ]
> +    ++ stdenv.lib.optional isPy3k robotframework-python3;

From https://pypi.org/project/robotframework-python3/:

> Compatible with Python 2.7

So I think we should use `robotframework-python3` in both cases. This way we can get rid of `postPatch`.
