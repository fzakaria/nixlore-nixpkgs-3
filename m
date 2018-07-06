From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfx: init at 1.3.1
Date: Fri, 06 Jul 2018 16:13:46 +0000
Message-ID: <42815.rc200701421@nixpkgs.nixlore.dev>
In-Reply-To: <42815.rc199322395@nixpkgs.nixlore.dev>
References: <42815@nixpkgs.nixlore.dev> <42815.rc199322395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42815#discussion_r200701421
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

As the package seems unmaintained, I'd say we just go with your change. However, please add a link to your PR as a comment.
