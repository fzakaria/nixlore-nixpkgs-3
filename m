From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Mon, 06 Mar 2017 16:38:16 +0000
Message-ID: <23024.rc104459552@nixpkgs.nixlore.dev>
In-Reply-To: <23024.rc104418316@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev> <23024.rc104418316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#discussion_r104459552
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -19,10 +20,15 @@ in pythonPackages.buildPythonApplication rec {
>        --replace /etc $out/etc \
>        --replace /lib/systemd $out/lib/systemd \
>        --replace 'self.init_system = ""' 'self.init_system = "systemd"'
> +    substituteInPlace cloudinit/sources/DataSourceAltCloud.py \
> +      --replace /sbin/modprobe ''${kmod}/bin/modprobe \
> +      --replace /sbin/udevadm ''${systemd}/bin/udevadm

Oops, that's wrong. Nothing broke when I removed those, so doesn't seem to be necessary.
