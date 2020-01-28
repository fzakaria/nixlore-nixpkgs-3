From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Tue, 28 Jan 2020 19:32:06 +0000
Message-ID: <75885.rc372011399@nixpkgs.nixlore.dev>
In-Reply-To: <75885.rc371971894@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.rc371971894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r372011399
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

Sorry for many comments, but I've figured out that it'll not work for old kernels, so, we need to have `broken = versionOlder kernel.version "4.12";` in `meta` as https://github.com/electrified/asus-wmi-sensors#how-to-install saying that 4.12 or older is required. After adding it, this change successfully pass the `nixpkgs-review` and produces the following packages: 
```
11 package built:
linuxPackages-libre.asus-wmi-sensors linuxPackages.asus-wmi-sensors linuxPackages_4_14.asus-wmi-sensors linuxPackages_5_4.asus-wmi
-sensors linuxPackages_hardened.asus-wmi-sensors linuxPackages_latest-libre.asus-wmi-sensors linuxPackages_latest_hardened.asus-wm
i-sensors linuxPackages_latest_xen_dom0.asus-wmi-sensors linuxPackages_testing_bcachefs.asus-wmi-sensors linuxPackages_testing_har
dened.asus-wmi-sensors linuxPackages_xen_dom0.asus-wmi-sensors
```

W/o it it fails following way:
```
3 package marked as broken and skipped:
linuxPackages_5_3.asus-wmi-sensors linuxPackages_hardkernel_4_14.asus-wmi-sensors linuxPackages_hardkernel_latest.asus-wmi-sensors

2 package failed to build:
linuxPackages_4_4.asus-wmi-sensors linuxPackages_4_9.asus-wmi-sensors
```
