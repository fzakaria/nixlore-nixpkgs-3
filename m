From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3 - staging rebase
Date: Thu, 23 May 2019 00:47:56 +0000
Message-ID: <60888.rc286739897@nixpkgs.nixlore.dev>
In-Reply-To: <60888.rc286315766@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev> <60888.rc286315766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888#discussion_r286739897
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -26,14 +26,11 @@ buildPythonPackage rec {
> [...]
> -    # https://github.com/Kozea/pygal/issues/430
> -    pytestrunner
> +    (pytestrunner.override {pytest = pytest_3;})
>    ];
>  
>    checkInputs = [
> -    pytest
> +    pytest_3

I'm inclined to use `substituteInPlace` because: 1. it's already fixed in upstream 2. we might forget the reasons behind using `pytest_3` and leave it in future version bumps.
