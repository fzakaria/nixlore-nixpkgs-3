From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-dependency: fix build
Date: Fri, 26 Apr 2019 19:31:10 +0000
Message-ID: <60280.rc279076982@nixpkgs.nixlore.dev>
In-Reply-To: <60280.rc279072753@nixpkgs.nixlore.dev>
References: <60280@nixpkgs.nixlore.dev> <60280.rc279072753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60280#discussion_r279076982
X-GitHub-Login: marsam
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

you're right, fixed. thanks!
