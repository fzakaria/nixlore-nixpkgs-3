From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: Fix my mistakes
Date: Fri, 05 Jun 2020 19:56:28 +0000
Message-ID: <86283.c639761062@nixpkgs.nixlore.dev>
In-Reply-To: <86283@nixpkgs.nixlore.dev>
References: <86283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86283#issuecomment-639761062
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected an issue with systemd's cross-compilation to this PR.

Since https://github.com/NixOS/nixpkgs/commit/05d26adb0ad90ec17ad38a0ed638e9be33cbc7c7, `nix-build -A pkgsCross.aarch64-multiplatform.systemd` fails with the following:
```
...
Option prefix is: /nix/store/0rjxdagi2y3crgf8a5n809zhwy5gwxrz-systemd-245.3-aarch64-unknown-linux-gnu [default: /usr]
Found ninja-1.10.0 at /nix/store/2cjrhrq96f4bb20yywnd4zgbqv87g21m-ninja-1.10.0/bin/ninja
Using 'STRIP' from environment with value: 'aarch64-unknown-linux-gnu-strip'
Using 'STRIP' from environment with value: 'aarch64-unknown-linux-gnu-strip'
building
build flags: -j12 -l12
[602/1257] Generating stub.so with a custom commandstemd_userdb-glue.c.o'.o'K[Kn-gperf.c.o'[KKo'o'
FAILED: src/boot/efi/stub.so
/nix/store/41vfz2mi98j2wkgqx6ggj71bl314f604-gcc-wrapper-9.3.0/bin/ld -o src/boot/efi/stub.so -T /nix/store/zp7a35566pc4vvq3rfnzm8f3xzadd2vk-gnu-efi-3.0.11-aarch64-unknown-linux-gnu/lib/elf_aarch64_efi.lds -shared -Bsymbolic -nostdlib -znocombreloc -L /nix/store/zp7a35566pc4vvq3rfnzm8f3xzadd2vk-gnu-efi-3.0.11-aarch64-unknown-linux-gnu/lib /nix/store/zp7a35566pc4vvq3rfnzm8f3xzadd2vk-gnu-efi-3.0.11-aarch64-unknown-linux-gnu/lib/crt0-efi-aarch64.o --defsym=EFI_SUBSYSTEM=0xa src/boot/efi/disk.c.o src/boot/efi/graphics.c.o src/boot/efi/measure.c.o src/boot/efi/pe.c.o src/boot/efi/util.c.o src/boot/efi/linux.c.o src/boot/efi/splash.c.o src/boot/efi/stub.c.o -lefi -lgnuefi /nix/store/jj72ah48qnr2qx8bawd62wj3s9fcfndm-aarch64-unknown-linux-gnu-stage-final-gcc-debug-9.3.0/lib/gcc/aarch64-unknown-linux-gnu/9.3.0/libgcc.a
/nix/store/bfi8cjnhmqs8nd79ryr9n23myvlwhc4l-binutils-2.34/bin/ld: cannot represent machine `aarch64'
[613/1257] Generating boot.c.o with a custom commandwn-core@sta/nspawn-oci.c.o'.o'
ninja: build stopped: subcommand failed.
builder for '/nix/store/fwzs1q8qvfjz43lmiaxs3addxls6rxx3-systemd-245.3-aarch64-unknown-linux-gnu.drv' failed with exit code 1
```
https://gist.github.com/da2b61d3f18656acf5a94a7f3193ceeb

With the important bit being `cannot represent machine `aarch64'`

* * *

With that said, this may not be the PR that introduced the actual regression, but only the PR that made it fail in this particular exact way. The cause may be deeper, and introduced whenever the issue that caused #86229 was introduced (introduced in 9073a0cb8b2f419785a60969e11e96733f29b200). Bisecting this does not look trivial.

Any idea?

The failure seems related to GNU EFI, as this allows the build to complete:
```diff
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 00a545ed3f5..7f9d9e7f3ad 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -141,7 +141,7 @@ in stdenv.mkDerivation {
     "-Dsystem-gid-max=999"
     # "-Dtime-epoch=1"
 
-    (if !stdenv.hostPlatform.isEfi then "-Dgnu-efi=false" else "-Dgnu-efi=true")
+    (if /*!stdenv.hostPlatform.isEfi*/ true then "-Dgnu-efi=false" else "-Dgnu-efi=true")
     "-Defi-libdir=${toString gnu-efi}/lib"
     "-Defi-includedir=${toString gnu-efi}/include/efi"
     "-Defi-ldsdir=${toString gnu-efi}/lib"

```
