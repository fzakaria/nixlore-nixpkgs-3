From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Mon, 03 Feb 2020 17:48:49 +0000
Message-ID: <75885.rc374246323@nixpkgs.nixlore.dev>
In-Reply-To: <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.patch.a1cc2796302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r374246323
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asus-wmi-sensors/default.nix b/pkgs/os-specific/linux/asus-wmi-sensors/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "TARGET=${kernel.modDirVersion}"
> +    "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> +    "MODDESTDIR=${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux HWMON (lmsensors) sensors driver for various ASUS Ryzen and Threadripper motherboards";
> +    homepage = https://github.com/electrified/asus-wmi-sensors;

```suggestion
    homepage = "https://github.com/electrified/asus-wmi-sensors";
```
