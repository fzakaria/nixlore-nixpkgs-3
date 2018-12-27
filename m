From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Thu, 27 Dec 2018 20:45:24 +0000
Message-ID: <51846.rc244222873@nixpkgs.nixlore.dev>
In-Reply-To: <51846.rc243966078@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev> <51846.rc243966078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#discussion_r244222873
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -612,6 +612,7 @@ in {
>    pyqt5 = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt/5.x.nix {
>      pythonPackages = self;
>    };
> +  pyqt5_with_qtwebkit = self.pyqt5.override { withWebKit = true; };

There can still be a collision on application level. Should I we move `pyqt5_with_qtwebkit` uses from `propagatedBuildInputs` to wrappers modifying `PYTHONPATH`? Or maybe use `python.withPackages`?
