From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Sun, 24 Feb 2019 23:22:47 +0000
Message-ID: <56312.rc259647358@nixpkgs.nixlore.dev>
In-Reply-To: <56312.rc259645925@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.rc259645925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259647358
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -15,24 +15,28 @@
> [...]
> +    sha256 = "52119435ba73ddd5e697dae7bec8b93a048bc738720b81691ebd4b4d81d2d762";
>    };
>  
>    buildInputs = [ setuptools pytestrunner ];
>    checkInputs = [ pytest pytest-asyncio twisted treq tornado aiohttp ];
>    propagatedBuildInputs = [ uritemplate ];
>  
> +  postConfigure = ''

fixed.
