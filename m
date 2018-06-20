From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Wed, 20 Jun 2018 13:52:30 +0000
Message-ID: <39225.c398757254@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-398757254
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data point: This issue is reproducible using the kernel config of ARCH. Therefore this is not a config flag breaking Nixos. Use the "stable" test in nixos/tests/zfs.nix with the following: 
```
pkgs.linuxManualConfig {
    inherit (pkgs) stdenv hostPlatform;
    inherit (pkgs.linux_4_16) src;
    version = "${pkgs.linux_4_16.version}-ARCH";
    configfile = ...;
    allowImportFromDerivation = true;
    kernelPatches = [ pkgs.kernelPatches.modinst_arg_list_too_long ];
  };
```
with configfile being [arch-kernel.config.txt](https://github.com/NixOS/nixpkgs/files/2119559/arch-kernel.config.txt)

I'll git bisect v4.15->v4.16 in the next few days in the hopes of finding the offensive kernel commit.
