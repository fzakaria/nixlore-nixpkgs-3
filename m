From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 14:49:42 +0000
Message-ID: <58634.rc270904948@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270686409@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270686409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270904948
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix b/pkgs/desktops/deepin/deepin-desktop-schemas/default.nix
> @@ -27,13 +28,36 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> +    searchHardCodedPaths
> +    patchShebangs .

Let me see if I understand: `patchShebangs` should be used only with files that are used for building the package. If the file is installed, it should not be patched this way because it will bring a dependency that may be available only on the build platform. _So in this case, how should it be patched?_

`patchShebans .` is doing the following:
```
patching script interpreter paths in .
./misc/icons/install_to_hicolor.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3"
./misc/etc/acpi/powerbtn.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh"
./misc/etc/grub.d/35_deepin_gfxmode: interpreter directive changed from "/bin/sh" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh"
./misc/scripts/dde-system-daemon-power-refresh.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh"
./debian/rules: interpreter directive changed from "/usr/bin/make -f" to "/nix/store/8n7v99ii7cg694pz0cfch422zvkdqfv4-gnumake-4.2.1/bin/make -f"
./debian/reconfigure-dde-daemon: interpreter directive changed from "/bin/sh" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh"
./network/examples/python/main.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3"
./network/examples/python/gen_dbus_code.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash"
./network/examples/set_wired_static_ip.sh: interpreter directive changed from " /bin/bash" to "/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash"
./network/nm_generator/gen_nm_consts.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3"
```
From those it seems that only `35_deepin_gfxmode` is being installed. What should be done with it?
