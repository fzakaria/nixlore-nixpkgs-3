From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] piexif: 1.0.13 -> 1.1.2 (and bunch of other packages)
Date: Tue, 27 Nov 2018 21:23:56 +0000
Message-ID: <49409.rc236851700@nixpkgs.nixlore.dev>
In-Reply-To: <49409.patch.fd6e6dcfa1ed@nixpkgs.nixlore.dev>
References: <49409@nixpkgs.nixlore.dev> <49409.patch.fd6e6dcfa1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49409#discussion_r236851700
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remotecv/install_requires.patch b/pkgs/development/python-modules/remotecv/install_requires.patch
> @@ -0,0 +1,16 @@
> [...]
> +     },
> +
> +     install_requires=[
> +-        "argparse>=1.2.1,<1.3.0",
> +-        "pyres>=1.5,<1.6",
> +-        "Pillow>=4.3.0,<5.2.0",
> ++        "pyres>=1.5",
> ++        "Pillow>=4.3.0",

I'm not sure if we want version constraints without upper bounds here. When major bumps happen (and `remotecv` isn't compatible with them) we may end up having succeeding packages with broken build products.

I recommend something like `pyres>=1.5,<2.0`.
