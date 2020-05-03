From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (staging) systemd fails to cross compile to arm
Date: Sun, 03 May 2020 10:15:34 +0000
Message-ID: <86644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86644
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `systemd-boot` with `EFI` support uses host `cc` and `ld` correctly but with target arch set to `arm` resulting in

```
/nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/ld -o src/boot/efi/systemd_boot.so -T /nix/store/zkghrargax07rq16d6wa4r68wa1d7p30-gnu-efi-3.0.11-armv7l-unknown-linux-gnueabihf/lib/elf_arm_efi.lds -shared -Bsymbolic -nostdlib -znocombreloc -L /nix/store/zkghrargax07rq16d6wa4r68wa1d7p30-gnu-efi-3.0.11-armv7l-unknown-linux-gnueabihf/lib /nix/store/zkghrargax07rq16d6wa4r68wa1d7p30-gnu-efi-3.0.11-armv7l-unknown-linux-gnueabihf/lib/crt0-efi-arm.o --defsym=EFI_SUBSYSTEM=0xa src/boot/efi/disk.c.o src/boot/efi/graphics.c.o src/boot/efi/measure.c.o src/boot/efi/pe.c.o src/boot/efi/util.c.o src/boot/efi/boot.c.o src/boot/efi/console.c.o src/boot/efi/crc32.c.o src/boot/efi/random-seed.c.o src/boot/efi/sha256.c.o src/boot/efi/shim.c.o -lefi -lgnuefi /nix/store/ppbczakh03k4ag97v966bh5aw6ps7dqr-armv7l-unknown-linux-gnueabihf-stage-final-gcc-debug-9.3.0/lib/gcc/armv7l-unknown-linux-gnueabihf/9.3.0/libgcc.a
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: cannot represent machine `arm'
```

Workaround is to disable `EFI` completely by adding the following to `mesonFlags`
```
(if stdenv.hostPlatform != stdenv.targetPlatform then "-Defi=false" else "")
```

but I would like to fix this correctly.

There's also `-Defi-ld` flag which can be used to pass another `ld` but I'm not sure if using target's `ld` is the right approach here.

**To Reproduce**

Cross-build to `armv7l` with current staging.

```
nixpkgs.crossSystem.system = "armv7l-linux";
```

**Notify maintainers**

Ping cross gurus @Mic92 @Ericson2314 @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86644
