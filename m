From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: 3.2.4 -> 3.3.2 plus new dependencies
Date: Tue, 22 Jan 2019 15:33:37 +0000
Message-ID: <54466.rc249831098@nixpkgs.nixlore.dev>
In-Reply-To: <54466.patch.3c38d22596eb@nixpkgs.nixlore.dev>
References: <54466@nixpkgs.nixlore.dev> <54466.patch.3c38d22596eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54466#discussion_r249831098
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -65,7 +70,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  doCheck = false;
> +  checkInputs = with python3Packages; [ pytest ];
> +
> +  checkPhase = ''
> +    py.test electrum/tests
> +  '';
>  
>    doInstallCheck = true;

Please merge `installCheckPhase` into `checkPhase`.
