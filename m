From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Mon, 02 Jul 2018 18:21:14 +0000
Message-ID: <42874.c401891361@nixpkgs.nixlore.dev>
In-Reply-To: <42874@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#issuecomment-401891361
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use cases I know are roughly:

- firmware flashers depending on cross-built firmware packages (e.g. U-Boot or Trusted Firmware): `xbursttools` as mentioned, `odroid-xu3-bootloader` could be using it already, `tegra-uboot-flasher` if I ever get around to packaging it
- QEMU/other emulators for those same firmware packages
- U-Boot on aarch64 might need a ARM cross compiler for some boards in the future
- Also for an U-Boot dev shell you need a cross compiler for all of the 10+ architectures it supports
- Kernel on aarch64 might need a ARM cross compiler (this is a tough choice since in native builds on aarch64 the native ARM compiler could be run on some machines, but not for example on the ThunderX  machine we currently have on Hydra) in the future/depending on some config options
- Embedded environments like the Arduino IDE need the AVR / ARM cross compiler + libc (if it's a good idea to un-vendor those in the first place)

Also `stdenv_32bit` and `callPackage_i686` which are conceptually similar are used for many things.
