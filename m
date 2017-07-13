From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump slurm, add pyslurm
Date: Thu, 13 Jul 2017 06:54:59 +0000
Message-ID: <27350.rc127140409@nixpkgs.nixlore.dev>
In-Reply-To: <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
References: <27350@nixpkgs.nixlore.dev> <27350.patch.b917a8760ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27350#discussion_r127140409
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -25,8 +30,8 @@ stdenv.mkDerivation rec {
>      ] ++ stdenv.lib.optional (gtk2 == null)  "--disable-gtktest";
>  
>    preConfigure = ''
> -    substituteInPlace ./doc/html/shtml2html.py --replace "/usr/bin/env python" "${python.interpreter}"
> -    substituteInPlace ./doc/man/man2html.py --replace "/usr/bin/env python" "${python.interpreter}"
> +    patchShebangs ./doc/html/shtml2html.py
> +    patchShebangs ./doc/man/man2html.py

Solution is ok. Often I just prefer the shotgun method and use `patchShebangs .` to avoid future shebangs maintenance.
