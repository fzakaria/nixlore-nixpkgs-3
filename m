From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pyqt5: make qtwebkit optional, disable by default
Date: Wed, 26 Dec 2018 09:09:14 +0000
Message-ID: <51846.rc243966078@nixpkgs.nixlore.dev>
In-Reply-To: <51846.patch.07a67363b73d@nixpkgs.nixlore.dev>
References: <51846@nixpkgs.nixlore.dev> <51846.patch.07a67363b73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51846#discussion_r243966078
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -612,6 +612,7 @@ in {
>    pyqt5 = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt/5.x.nix {
>      pythonPackages = self;
>    };
> +  pyqt5_with_qtwebkit = self.pyqt5.override { withWebKit = true; };

Could you add a comment here explaining that this one should *not* be used by any Python libraries (so `pkgs/development/python-modules/*`) to avoid potential collisions.
