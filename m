From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubber: 1.3 -> 1.4
Date: Sun, 01 Jan 2017 16:22:54 +0000
Message-ID: <21565.rc94286081@nixpkgs.nixlore.dev>
In-Reply-To: <21565.patch.b11264a28265@nixpkgs.nixlore.dev>
References: <21565@nixpkgs.nixlore.dev> <21565.patch.b11264a28265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21565#discussion_r94286081
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/rubber/default.nix b/pkgs/tools/typesetting/rubber/default.nix
> @@ -1,23 +1,34 @@
> [...]
> -    sha256 = "09715apfd6a0haz1mqsxgm8sj4rwzi38gcz2kz020zxk5rh0dksh";
> +    url = "https://launchpad.net/rubber/trunk/${version}/+download/${name}.tar.gz";
> +    sha256 = "1d7hq19vpb3l31grldbxg8lx1qdd18f5f3gqw96q0lhf58agcjl2";
>    };
>  
> -  buildInputs = [ python2Packages.python texinfo ];
> -  nativeBuildInputs = [ python2Packages.wrapPython ];
> +  nativeBuildInputs = [ pypkgs.wrapPython ];

`wrapPython` is provided by `buildPythonApplication`
