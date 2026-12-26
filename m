From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: cleanup, fix
Date: Sat, 26 Dec 2026 19:05:44 +0000
Message-ID: <607566.rc5062317128@nixpkgs.nixlore.dev>
In-Reply-To: <607566.patch.49514c8e6dce@nixpkgs.nixlore.dev>
References: <607566@nixpkgs.nixlore.dev> <607566.patch.49514c8e6dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607566#discussion_r5062317128
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226190544.HbZ54kSajs0C9xMmeLULje_lIurIylDizJIbOJmZn_c@z>

> diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
> @@ -1,32 +1,57 @@
> [...]
> +  postPatch =
> +    # setup.py calls setup() 5 times (cmakelang, cmake-annotate, cmake-format,
> +    # cmake-lint, cmake-parse), which is incompatible with PEP 517 builds.
> +    # Keep only the first setup() call, which contains all the code and console
> +    # script entry points, and rename the distribution to cmake-format.
> +    # The Python module name remains cmakelang.
> +    ''
> +      awk '/^setup\(/ { count++; if (count == 2) exit } { print }' setup.py > setup.py.tmp

I can't remember where awk is coming from
Should we add it as a native dependency ?
