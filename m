From: "voanhduy1512" <voanhduy1512@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-sensors: init at 0.0.1
Date: Sat, 01 Feb 2020 06:34:50 +0000
Message-ID: <75885.rc373762201@nixpkgs.nixlore.dev>
In-Reply-To: <75885.rc371971894@nixpkgs.nixlore.dev>
References: <75885@nixpkgs.nixlore.dev> <75885.rc371971894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75885#discussion_r373762201
X-GitHub-Login: voanhduy1512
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

Updated the PR with according to your comment. Thanks for catching that.
