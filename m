From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3 - staging rebase
Date: Sat, 04 May 2019 06:08:56 +0000
Message-ID: <60888.rc280970704@nixpkgs.nixlore.dev>
In-Reply-To: <60888.patch.4cf439c4162d@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev> <60888.patch.4cf439c4162d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888#discussion_r280970704
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -29,11 +29,11 @@ buildPythonPackage rec {
>  
>      # Should be a check input, but upstream lists it under "setup_requires".
>      # https://github.com/Kozea/pygal/issues/430
> -    pytestrunner
> +    (pytestrunner.overrideAttrs (oldAttrs: oldAttrs // { pytest = pytest_3; }))

`(pytestrunner.override {pytest = pytest_3;})`
