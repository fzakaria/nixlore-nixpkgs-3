From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HPLIP: Fix PostScript printers, installed utilities
Date: Thu, 21 Sep 2017 11:50:31 +0000
Message-ID: <29616.rc140219255@nixpkgs.nixlore.dev>
In-Reply-To: <29616.rc140156501@nixpkgs.nixlore.dev>
References: <29616@nixpkgs.nixlore.dev> <29616.rc140156501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29616#discussion_r140219255
X-GitHub-Login: ttuegel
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

I can answer that. `wrapPythonPrograms` ignores symlinks because you have to do this gymnastics of patching the target, deleting the symlink, and creating a wrapper directly to the target. I think it doesn't want to implement this logic because it assumes you can just call `wrapPythonPrograms` on the actual target, but we can't do that here.
