From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pymol: 2.1.0 -> 2.3.0
Date: Sat, 25 Jan 2020 10:54:26 +0000
Message-ID: <78437.rc370927159@nixpkgs.nixlore.dev>
In-Reply-To: <78437.patch.337662855748@nixpkgs.nixlore.dev>
References: <78437@nixpkgs.nixlore.dev> <78437.patch.337662855748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78437#discussion_r370927159
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -18,35 +13,44 @@ let
> [...]
>  
>    postInstall = with python3Packages; ''
>      wrapProgram $out/bin/pymol \
> -      --prefix PYTHONPATH : ${makeSearchPathOutput "lib" python3.sitePackages [ Pmw tkinter ]}
> +      --prefix PYTHONPATH : ${lib.makeSearchPathOutput "lib" python3.sitePackages [ Pmw tkinter ]}
> +
> +    mkdir -p "$out/share/icons/"
> +    ln -s ../../lib/python/pymol/pymol_path/data/pymol/icons/icon2.svg "$out/share/icons/pymol.svg"

Doesn't this create a (broken) link into the build directory?
