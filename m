From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyexiv2: 0.3.2 -> 2.1.0
Date: Fri, 27 Mar 2020 04:49:57 +0000
Message-ID: <82771.rc399034091@nixpkgs.nixlore.dev>
In-Reply-To: <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
References: <82771@nixpkgs.nixlore.dev> <82771.patch.2e660b086636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82771#discussion_r399034091
X-GitHub-Login: FRidh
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

postPatch
