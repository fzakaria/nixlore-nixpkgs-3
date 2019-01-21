From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:20:10 +0000
Message-ID: <54425.rc249488515@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194645680@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194645680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249488515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -23,6 +23,8 @@ let generic = { version, sha256 }:
>        ++ stdenv.lib.optionals (!isPy3k) [ funcsigs ]
>        ++ stdenv.lib.optionals (pythonOlder "3.6") [ pathlib2 ];
>  
> +    # https://hydra.nixos.org/build/87478471/nixlog/1
> +    doCheck = false;

That's for `pytest_32` used by `celery`. This has been fixed in fae1f7afc144ba11bc8fa340878b85956291280b, which will be merged with https://github.com/NixOS/nixpkgs/pull/54306.
