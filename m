From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-dependency: fix build
Date: Fri, 26 Apr 2019 19:15:13 +0000
Message-ID: <60280.rc279072753@nixpkgs.nixlore.dev>
In-Reply-To: <60280.patch.8d0e3ad603dd@nixpkgs.nixlore.dev>
References: <60280@nixpkgs.nixlore.dev> <60280.patch.8d0e3ad603dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60280#discussion_r279072753
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-dependency/default.nix b/pkgs/development/python-modules/pytest-dependency/default.nix
> @@ -9,7 +9,16 @@ buildPythonPackage rec {
>      sha256 = "bda0ef48e6a44c091399b12ab4a7e580d2dd8294c222b301f88d7d57f47ba142";
>    };
>  
> -  propagatedBuildInputs = [ pytest ];
> +  nativeBuildInputs = [ pytest ];

If you do this it doesn't add `pytest` to `result/nix-support/propagated-build-inputs`.
Since it's in the `install_requires` of pytest-dependency I think that is desirable.

What I'd suggest, is to add `pytest` to `propagatedBuildInputs` and `checkInputs`.
