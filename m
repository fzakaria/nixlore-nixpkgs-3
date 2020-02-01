From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Sat, 01 Feb 2020 22:15:17 +0000
Message-ID: <75885.rc373805391@nixpkgs.nixlore.dev>
In-Reply-To: <75885.rc371971894@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.rc371971894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r373805391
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

I think other packages using following format for maintainers, so, would be good to use it here as well:

```
maintainers = with maintainers; [ Frostman ];
```

Additionally, master was switched to 5.5 kernel, so, I've verified it against the new kernel as well.

Thanks
