From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HPLIP: Fix PostScript printers, installed utilities
Date: Thu, 21 Sep 2017 06:15:35 +0000
Message-ID: <29616.rc140156501@nixpkgs.nixlore.dev>
In-Reply-To: <29616.patch.1e2ebee42a71@nixpkgs.nixlore.dev>
References: <29616@nixpkgs.nixlore.dev> <29616.patch.1e2ebee42a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29616#discussion_r140156501
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -144,10 +146,30 @@ pythonPackages.buildPythonApplication {
>      rm $out/etc/udev/rules.d/56-hpmud.rules
>    '';
>  
> -  postFixup = ''
> -    wrapProgram $out/lib/cups/filter/hpps \
> -      --prefix PATH : "${nettools}/bin"
> +  # The installed executables are just symlinks into $out/share/hplip,
> +  # but wrapPythonPrograms ignores symlinks. We cannot replace the Python

@abbradar you recall whether that is on purpose?
