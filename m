From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 18:49:45 +0000
Message-ID: <63007.rc293527229@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.04b7c8f571bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293527229
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-testmon/default.nix b/pkgs/development/python-modules/pytest-testmon/default.nix
> @@ -9,20 +9,18 @@
> [...]
>    };
>  
> -  doCheck = false; # tests written in Python 2; library compiles and runs properly otherwise.
> -  buildInputs = with pkgs; [ glibcLocales ];
> -  propagatedBuildInputs = with pythonPackages; [ pytest coverage ];
> -  preConfigure = ''
> -    export LC_ALL="en_US.UTF-8"
> +  buildInputs = with pythonPackages; [ pytest coverage ];

We should still propagate `coverage` though.
