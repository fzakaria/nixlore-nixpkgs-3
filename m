From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jira: fix build
Date: Sun, 03 Jun 2018 16:56:14 +0000
Message-ID: <41419.rc192596081@nixpkgs.nixlore.dev>
In-Reply-To: <41419.patch.11bfd13e3ab2@nixpkgs.nixlore.dev>
References: <41419@nixpkgs.nixlore.dev> <41419.patch.11bfd13e3ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41419#discussion_r192596081
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jira/default.nix b/pkgs/development/python-modules/jira/default.nix
> @@ -12,7 +14,7 @@ buildPythonPackage rec {
>    };
>  
>    buildInputs = [ glibcLocales pytest pytestcov pytestrunner pbr ];
> -  propagatedBuildInputs = [ requests requests_oauthlib requests_toolbelt defusedxml ];
> +  propagatedBuildInputs = [ requests requests_oauthlib requests_toolbelt defusedxml sphinx pbr ];

Are  `sphinx` and `pbr` really needed at runtime? If they're used only for building, why propagate them?
