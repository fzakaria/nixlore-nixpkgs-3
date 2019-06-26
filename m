From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:02:41 +0000
Message-ID: <63821.rc297865527@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297802736@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297802736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297865527
X-GitHub-Login: JohnAZoidberg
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

`optionals` takes a list and returns either that list or the empty list.
`optional` takes an element and returns either that element wrapped in a list or the empty list.

Yes, I also think it's better to have all the logic in the package file, since it's not really a personal choice here but a platform choice that changes how to build the package.
