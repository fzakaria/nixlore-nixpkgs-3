From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 12:51:35 +0000
Message-ID: <44446.rc207735454@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207705676@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207705676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207735454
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

Ah, I see. Then we should simply patch `robotsuite`'s `setup.py`:
```
postPatch = ''
  substituteInPlace setup.py \
    --replace robotframework-python3 robotframework
'';
