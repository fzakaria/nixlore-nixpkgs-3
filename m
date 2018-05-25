From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyezminc: init at 1.2
Date: Fri, 25 May 2018 22:13:20 +0000
Message-ID: <41086.rc191020016@nixpkgs.nixlore.dev>
In-Reply-To: <41086.rc191014290@nixpkgs.nixlore.dev>
References: <41086@nixpkgs.nixlore.dev> <41086.rc191014290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41086#discussion_r191020016
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyezminc/default.nix b/pkgs/development/python-modules/pyezminc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  nativeBuildInputs = [ cython ];
> +  buildInputs = [ netcdf hdf5 libminc ezminc ];
> +  propagatedBuildInputs = [ numpy scipy ];
> +
> +  preBuild = "export CFLAGS='-fpermissive'";
> +
> +  doCheck = false;  # e.g., expects test data in /opt

I think they're available as a tarball somewhere so in principle they could be included in this package or another one (e.g. BEAST, not yet Nixified)
