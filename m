From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput update
Date: Tue, 26 Sep 2017 07:09:44 +0000
Message-ID: <29784.rc140972445@nixpkgs.nixlore.dev>
In-Reply-To: <29784.rc140967278@nixpkgs.nixlore.dev>
References: <29784@nixpkgs.nixlore.dev> <29784.rc140967278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29784#discussion_r140972445
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -18,7 +18,11 @@ python3Packages.buildPythonApplication rec {
>      popd
>    '';
>  
> -  setupHook = ./setup-hook.sh;
> +  postPatch = ''
> +    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py

I'm pretty sure nothing will break since most Meson-built derivations (there are currently only a few) patch ELF executables after compilation or set LD_LIBRARY_PATH:

https://github.com/NixOS/nixpkgs/blob/699231ed78ca41db175579bb1d7790a20beb75c4/pkgs/tools/filesystems/sshfs-fuse/default.nix#L33-L35
https://github.com/NixOS/nixpkgs/blob/35f89413e288f91837c625d38ac63eca9c2714b8/pkgs/os-specific/linux/firmware/fwupd/default.nix#L46-L50
https://github.com/NixOS/nixpkgs/blob/efeef044bef9cdcb7ee8431a8c174a7a20be93c7/pkgs/development/libraries/appstream-glib/default.nix#L31-L35

We would be able to throw this fixup out of Meson derivations.
