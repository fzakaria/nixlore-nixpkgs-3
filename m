From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 18:51:43 +0000
Message-ID: <63007.rc293528018@nixpkgs.nixlore.dev>
In-Reply-To: <63007.patch.cfd470dc5f88@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.patch.cfd470dc5f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293528018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -9,15 +9,14 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "06136f03d5b361718b8d0d234042f7b2f203910d8568f63df2f866b547b3d4b9";
>    };
>  
>    doCheck = true;
> -  propagatedBuildInputs = with pythonPackages; [ colorama docopt pytest watchdog ];
> +  buildInputs = with pythonPackages; [ colorama docopt pytest watchdog ];

These should still be propagated...
That comment only meant for pytest.
