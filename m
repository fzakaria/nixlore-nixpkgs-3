From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 17:39:20 +0000
Message-ID: <54425.rc249535253@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249489825@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249489825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249535253
X-GitHub-Login: eadwu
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

Switched `pythonPackages` from `python3Packages` to `python36Packages` and everything still builds so I'll keep it at `python36Packages`. At least based off `staging-next` on my local `nixpkgs` branch.
