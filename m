From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 20:39:35 +0000
Message-ID: <46667.rc217836130@nixpkgs.nixlore.dev>
In-Reply-To: <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.patch.397e15f89e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r217836130
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -67,8 +61,8 @@ stdenv.mkDerivation rec {
>        under the terms of the GNU Public License (GPL).
>        '';
>      homepage = http://lammps.sandia.gov;
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> -    maintainers = with lib.maintainers; [ costrouc ];
> +    license = licenses.gpl2;
> +    platforms = [ "x86_64-linux" ];

The previous version actual did build on `aarch64`. I guess we could leave it as `platforms.linux` and see if it builds on arm.
