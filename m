From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.{websockets,_uvicorn,python-eng?= =?utf-8?q?ineio}:_bump_an=E2=80=A6?=
Date: Mon, 16 Sep 2019 21:23:46 +0000
Message-ID: <68939.rc324892510@nixpkgs.nixlore.dev>
In-Reply-To: <68939.patch.80d1a3b37cdb@nixpkgs.nixlore.dev>
References: <68939@nixpkgs.nixlore.dev> <68939.patch.80d1a3b37cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68939#discussion_r324892510
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -29,11 +33,18 @@ buildPythonPackage rec {
> [...]
> -  checkPhase = ''
> -    $out/bin/uvicorn --help
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "h11==0.8.*" "h11"
>    '';
>  
> -  patches = [ ./setup.patch ];

You should also remove the `setup.patch` file.
