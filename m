From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.{websockets,_uvicorn,python-eng?= =?utf-8?q?ineio}:_bump_an=E2=80=A6?=
Date: Mon, 16 Sep 2019 22:09:04 +0000
Message-ID: <68939.rc324907423@nixpkgs.nixlore.dev>
In-Reply-To: <68939.rc324893349@nixpkgs.nixlore.dev>
References: <68939@nixpkgs.nixlore.dev> <68939.rc324893349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68939#discussion_r324907423
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
> @@ -29,11 +33,18 @@ buildPythonPackage rec {
> [...]
> -  patches = [ ./setup.patch ];
> +  checkInputs = [ pytest requests ];
> +  checkPhase = ''
> +    pytest
> +  '';
> +  #checkPhase = ''
> +  #  $out/bin/uvicorn --help
> +  #'';

Yea, looks like i messed up a git rebase -i :(
