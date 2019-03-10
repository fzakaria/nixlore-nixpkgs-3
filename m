From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rbtools: fix tests
Date: Sun, 10 Mar 2019 23:55:09 +0000
Message-ID: <57258.rc264066210@nixpkgs.nixlore.dev>
In-Reply-To: <57258.patch.f24c7832689e@nixpkgs.nixlore.dev>
References: <57258@nixpkgs.nixlore.dev> <57258.patch.f24c7832689e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57258#discussion_r264066210
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
> @@ -16,10 +16,10 @@ buildPythonPackage rec {
> [...]
>    };
>  
> -  buildInputs = [ nose ];
> +  checkInputs = [ nose ];
>    propagatedBuildInputs = [ six ];
>  
> -  checkPhase = "nosetests";
> +  checkPhase = "LC_ALL=C nosetests";

Why was setting `LC_ALL` needed? 
We have https://github.com/NixOS/nixpkgs/commit/1fccd255953b6025a4d0342c2cf5641e5b6b6ced
