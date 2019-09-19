From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astropy: Disable tests
Date: Thu, 19 Sep 2019 08:09:03 +0000
Message-ID: <68687.rc326041465@nixpkgs.nixlore.dev>
In-Reply-To: <68687.patch.4c714c1f582d@nixpkgs.nixlore.dev>
References: <68687@nixpkgs.nixlore.dev> <68687.patch.4c714c1f582d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68687#discussion_r326041465
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -23,7 +24,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ numpy pytest ]; # yes it really has pytest in install_requires
>  
> -  checkInputs = [ pytest pytest-astropy ];
> +  checkInputs = [ pytest pytest-astropy bleach ];

I'me sure we need to add `bleach` for the moment, since the tests are disabled anyway.
