From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Thu, 29 Oct 2026 15:16:36 +0000
Message-ID: <580470.rc4414188323@nixpkgs.nixlore.dev>
In-Reply-To: <580470.patch.012db4a587ff@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev> <580470.patch.012db4a587ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#discussion_r4414188323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029151636.4LDfsoi6rF7FTu8-A62bD8SGCtTDZDJqtlybaSJbpqc@z>

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -165,13 +166,16 @@ stdenv.mkDerivation {
>        kernel_dev=${kernel.dev}
>        kernel_dev=''${kernel_dev#${builtins.storeDir}/}
>        kernel_dev=''${kernel_dev%%-linux*dev*}
> +      # sign after patching; aggregateModules needs scap.ko.cer
>        if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
>            sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
> +          ${lib.getExe buildPackages.kmodigest} $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko

Please place this in nativeBuildInputs instead
