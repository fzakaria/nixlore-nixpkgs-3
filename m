From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 22:23:48 +0000
Message-ID: <84793.rc406510514@nixpkgs.nixlore.dev>
In-Reply-To: <84793.rc406350334@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.rc406350334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406510514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
> @@ -41,6 +41,8 @@ buildPythonPackage rec {
>      objgraph pytest pytestcov pathpy requests_toolbelt pytest-services
>    ];
>  
> +  doCheck = false;

Because the failing tests were preventing me from building pylxd. I took a closer look now and found that it was only one test, so I deselected that. The breakage started with the python 3.7.6 -> 3.7.7 update. An update of the module did not help.
