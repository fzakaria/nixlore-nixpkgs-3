From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:24:03 +0000
Message-ID: <54425.rc249489825@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194645680@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194645680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249489825
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
> @@ -29,6 +29,8 @@ in buildPythonPackage rec {
>      sha256 = "11w0z2ycyh8kccj4y69zb7bxppiipcwwigg6jn1q9yrcsvz170jq";
>    };
>  
> +  # SyntaxError: invalid syntax
> +  doCheck = false;

A syntax error cannot be fixed by disabling tests. This is probably because celery does not support Python 3.7 yet: 932f0baec20c6b0947605115f78240d85ed926b4.
