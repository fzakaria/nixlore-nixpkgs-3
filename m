From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: multiple fixes
Date: Thu, 21 Mar 2019 15:11:44 +0000
Message-ID: <58035.rc267805854@nixpkgs.nixlore.dev>
In-Reply-To: <58035.rc267733517@nixpkgs.nixlore.dev>
References: <58035@nixpkgs.nixlore.dev> <58035.rc267733517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58035#discussion_r267805854
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-server-fixtures/default.nix b/pkgs/development/python-modules/pytest-server-fixtures/default.nix
> @@ -11,8 +11,8 @@ buildPythonPackage rec {
>      sha256 = "c89f9532f62cf851489082ece1ec692b6ed5b0f88f20823bea25e2a963ebee8f";
>    };
>  
> -  buildInputs = [ pytest ];
> -  propagatedBuildInputs = [ setuptools-git pytest-shutil pytest-fixture-config psutil requests future ];
> +  buildInputs = [ pytest_3 ];

Right, though they did say there would be a release soon https://github.com/manahl/pytest-plugins/issues/125#issuecomment-474980815.

This should be fine for now.
