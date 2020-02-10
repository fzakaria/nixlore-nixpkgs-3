From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbtools: 0.7.2 -> 1.0.2
Date: Mon, 10 Feb 2020 17:20:08 +0000
Message-ID: <79338.rc377203006@nixpkgs.nixlore.dev>
In-Reply-To: <79338.patch.9ff911614c8e@nixpkgs.nixlore.dev>
References: <79338@nixpkgs.nixlore.dev> <79338.patch.9ff911614c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79338#discussion_r377203006
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rbtools/default.nix b/pkgs/development/python-modules/rbtools/default.nix
> @@ -1,26 +1,26 @@
> [...]
>    };
>  
> -  checkInputs = [ nose ];
> -  propagatedBuildInputs = [ six setuptools ];
> +  propagatedBuildInputs = [ six texttable tqdm colorama setuptools ];
>  
> -  checkPhase = "LC_ALL=C nosetests";
> +  doCheck = false;

Why are the tests disabled? Include a comment in the expression explaining why the tests are disabled.
