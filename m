From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3 - staging rebase
Date: Thu, 23 May 2019 23:27:57 +0000
Message-ID: <60888.rc287169469@nixpkgs.nixlore.dev>
In-Reply-To: <60888.rc286315766@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev> <60888.rc286315766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888#discussion_r287169469
X-GitHub-Login: risicle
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

Okay, but it will make the other packages I fixed in this PR effectively unrelated - I fixed them to allow the `pytest_3` use to work.
