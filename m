From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sat, 09 Jun 2018 20:40:25 +0000
Message-ID: <41623.rc194238501@nixpkgs.nixlore.dev>
In-Reply-To: <41623.patch.163c83e901b8@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev> <41623.patch.163c83e901b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#discussion_r194238501
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -64,6 +64,11 @@ in buildPythonPackage {
>      runHook postConfigure
>    '';
>  
> +  # This patch from Arch Linux fixes Cura segfaulting on startup
> +  # https://github.com/Ultimaker/Cura/issues/3438
> +  # It can probably removed on 5.10.3
> +  patches = [ ./pyqt5-cura-crash.patch ];

We try to avoid local copies of available patches in nixpkgs. Please  `fetchpatch` this patch from the Arch Linux git repo instead:
https://git.archlinux.org/svntogit/packages.git/plain/repos/extra-x86_64/pyqt5-cura-crash.patch?id=6cfe64a3d1827e0ed9cc62f1683a53b582315f4f ,
see other examples in nixpkgs.
