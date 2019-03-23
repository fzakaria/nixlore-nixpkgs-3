From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 02:03:55 +0000
Message-ID: <58154.rc268377886@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268377886
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
> @@ -44,21 +45,20 @@ buildPythonPackage rec {
> [...]
> -    pytest
> -    pytestcov
>      requests-mock
> +    pytest_3
> +    pytestcov
>    ];
>  
>    patchPhase = ''

Can you make this `postPatch` while you're here?
If we were to ever add a `patches` to this they'd never get applied otherwise.
