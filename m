From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiormq: 9.6.4 -> 7.2.8; aio-pika: drop pythonRelaxDeps
Date: Fri, 01 Jan 2027 22:59:01 +0000
Message-ID: <609730.rc5119372280@nixpkgs.nixlore.dev>
In-Reply-To: <609730.patch.ea35cec9f32b@nixpkgs.nixlore.dev>
References: <609730@nixpkgs.nixlore.dev> <609730.patch.ea35cec9f32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609730#discussion_r5119372280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiormq/default.nix b/pkgs/development/python-modules/aiormq/default.nix
> @@ -10,23 +10,21 @@
> [...]
> -    hash = "sha256-GFeOwjSQ1+nxP9hgNoELoEInTmhhO0JnNeoe2qfWNcg=";
> +    hash = "sha256-7vSCS6mnT61dgjDFIBVltynmj7oFNsRJeQMMPRyVf8Y=";
>    };
> 
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "uv_build>=0.10.4,<0.11.0" uv_build
> +      --replace-fail "uv_build>=0.12.19,<0.13" uv_build

use `pythonRelaxBuildSystem`
