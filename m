From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 20:08:06 +0000
Message-ID: <63821.rc297844940@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297802736@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297802736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297844940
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

hmm, I think it's a matter of personal taste, but I personally like to see all logic in the file that pertains to how to construct that package. 

If you were going to offer [many variations of a package](https://github.com/NixOS/nixpkgs/blob/6ea5cf34b211b9ddcdb8a30cead68ee461b65c13/pkgs/top-level/python-packages.nix#L5408), this would make sense to me. But in this case, it seems all of it could be put into the nix file itself.

I don't feel super strong about this, but I'm sure someone else might :)
