From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 19:31:57 +0000
Message-ID: <64047.rc308014771@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc308009773@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc308009773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r308014771
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython_4_0 = callPackage ../development/python-modules/wxPython/4.0.nix {

They are [not fully API compatible](https://wxpython.org/Phoenix/docs/html/MigrationGuide.html). Any application that wants to target both Python 2 and 3 is probably going to use wxPython 4.0, but it might be possible to be compatible with both 3.0 and 4.0.

Making 4.0 the default for Python 3 will only make packages that currently fail to evaluate, fail to build.
