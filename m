From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:14:43 +0000
Message-ID: <63821.rc297869683@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297802736@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297802736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297869683
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig wafHook gnum4
> +    asciidoc docbook_xsl libxslt
> +    python pythonPackages.wrapPython
> +  ];
> +
> +  buildInputs = [ libbsd libcap bison openssl_1_1 python ]
> +    ++ lib.optional withSeccomp libseccomp
> +    ++ lib.optional stdenv.isLinux pps-tools;

Yep, not sure where to find the rendered documentation for lib.optional, but luckily it's [also just in a plain nix file](https://github.com/NixOS/nixpkgs/blob/b39f2efa182ea6e3d1be2a0e9e8a81771fdf4181/lib/lists.nix#L241).
