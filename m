From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfx: init at 1.3.1
Date: Sun, 01 Jul 2018 22:16:35 +0000
Message-ID: <42815.rc199363402@nixpkgs.nixlore.dev>
In-Reply-To: <42815.rc199322395@nixpkgs.nixlore.dev>
References: <42815@nixpkgs.nixlore.dev> <42815.rc199322395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42815#discussion_r199363402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfx/default.nix b/pkgs/development/python-modules/pdfx/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "metachris";
> +    repo = "pdfx";
> +    rev = "v${version}";
> +    sha256 = "1183k4h5qdf8y0imbir9ja3yzzsvdmqgbv3bi6dnkgr1wy2xfr0v";
> +  };
> +
> +  prePatch = ''
> +    sed -i -e "s|pdfminer2|pdfminer.six|" setup.py

Let's first wait for the maintainer's answer to https://github.com/metachris/pdfx/pull/28.
