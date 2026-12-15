From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Tue, 15 Dec 2026 01:45:53 +0000
Message-ID: <443520.c7720308954@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-7720308954
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working for the USB variant with this set of overrideAttrs (in addition to the patch I sent earlier):
```nix
    makeFlags = config.boot.kernelPackages.kernelModuleMakeFlags ++ [
      "KDIR=${config.boot.kernelPackages.kernel.dev}/lib/modules/${config.boot.kernelPackages.kernel.modDirVersion}/build"
      "KERNELRELEASE=${config.boot.kernelPackages.kernel.modDirVersion}"
      "INSTALL_MOD_PATH=$(out)"
      "INSTALL_MOD_DIR=kernel/drivers/net/wireless/aic8800"
      "INSTALL_MOD_STRIP=1"
      "DEPMOD=true"
    ];

    outputs = [ "out" ];
    installPhase = null;
    installTargets = [ "modules_install" ];
    installFlags = [
      "-C"
      "${config.boot.kernelPackages.kernel.dev}/lib/modules/${config.boot.kernelPackages.kernel.modDirVersion}/build"
      "M=$(PWD)/src/USB/aic8800"
    ];
```

The most important variables I think are KERNELRELEASE and INSTALL_MOD_PATH, and the installFlags have to be specified since we're now using the kernel's `make_modules` target. This is based on the way other people were refactoring other kernel modules (see the link I sent above)

Not going to bother making it work with the other variants though, not really familiar enough with the build structure and I only have the USB variant :P Hope this helps though
