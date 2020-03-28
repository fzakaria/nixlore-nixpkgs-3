From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Sat, 28 Mar 2020 21:48:59 +0000
Message-ID: <82771.rc399713599@nixpkgs.nixlore.dev>
In-Reply-To: <82771.rc399034091@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev> <82771.rc399034091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#discussion_r399713599
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexiv2/default.nix b/pkgs/development/python-modules/pyexiv2/default.nix
> @@ -1,28 +1,47 @@
> [...]
> -  '';
> +  buildInputs = [ python exiv2 pybind11 ];
>  
> -  preInstall = ''
> -    sed -i -e "s@    python_lib_path = get_python_lib(plat_specific=True)@    python_lib_path = \'/lib/python2.7/site-packages\'@" src/SConscript
> +  checkInputs = [ pytest psutil ];
> +
> +  patchPhase = ''

Done.
