From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Tue, 28 Jan 2020 18:14:07 +0000
Message-ID: <75885.rc371971894@nixpkgs.nixlore.dev>
In-Reply-To: <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r371971894
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asus-wmi-sensors/default.nix b/pkgs/os-specific/linux/asus-wmi-sensors/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  makeFlags = [
> +    "TARGET=${kernel.modDirVersion}"
> +    "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> +    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
> +  ];
> +
> +  meta = with stdenv.lib; {

I think it's missing maintainers list which is mandatory due to the https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md

I'm happy to be the maintainer for that package as I'm using it for my lab and following closely the project.
