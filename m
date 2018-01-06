From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcj fails to build pdftk
Date: Sat, 06 Jan 2018 06:20:25 +0000
Message-ID: <33509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33509
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
cjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/io/StreamOverflowException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/io/Streams
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/Arrays
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/Strings
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/encoders/HexEncoder
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/encoders/EncoderException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/encoders/DecoderException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/encoders/Encoder
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/util/encoders/Hex
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/CipherParameters
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/BufferedBlockCipher
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/CryptoException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/modes/CBCBlockCipher
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/params/KeyParameter
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/params/ParametersWithRandom
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/params/ParametersWithIV
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/OutputLengthException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/BlockCipher
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/paddings/PaddedBufferedBlockCipher
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/paddings/PKCS7Padding
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/paddings/BlockCipherPadding
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/engines/AESFastEngine
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/RuntimeCryptoException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/InvalidCipherTextException
gcjh --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/DataLengthException
gjar -cf java_lib.jar pdftk/com/lowagie/*/*/*/*.class pdftk/com/lowagie/*/*/*.class pdftk/com/lowagie/*/*.class pdftk/org/bouncycastle/*/*.class pdftk/org/bouncycastle/*/*/*.class pdftk/com/lowagie/text/pdf/fonts/Helvetica-Oblique.afm pdftk/com/lowagie/text/pdf/fonts/Courier.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica-BoldOblique.afm pdftk/com/lowagie/text/pdf/fonts/Courier-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Times-Roman.afm pdftk/com/lowagie/text/pdf/fonts/Times-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Courier-Oblique.afm pdftk/com/lowagie/text/pdf/fonts/Symbol.afm pdftk/com/lowagie/text/pdf/fonts/Courier-BoldOblique.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Times-Italic.afm pdftk/com/lowagie/text/pdf/fonts/ZapfDingbats.afm pdftk/com/lowagie/text/pdf/fonts/Times-BoldItalic.afm
gcj --encoding=UTF-8 --classpath="/nix/store/0x87qm5xcf0ihly73zn8aq6pmdfk1v6r-gcj-6.4.0/share/java/libgcj-6.4.0.jar:/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." -c java_lib.jar
make: Leaving directory '/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java'
build flags: SHELL=/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/bash -f Makefile.Debian VERSUFF=
make -f Makefile -iC /tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/pdftk/../java all
make[1]: Entering directory '/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java'
g++ -DPATH_DELIM=0x2f -DASK_ABOUT_WARNINGS=false -DUNBLOCK_SIGNALS -fdollars-in-identifiers -DPDFTK_VER=\"2.02\" -Wall -Wextra -Weffc++ -O2 -I/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/pdftk/../java pdftk.cc -c
pdftk.cc:33:21: fatal error: gcj/cni.h: No such file or directory
 #include <gcj/cni.h>
                     ^
compilation terminated.
make: *** [Makefile.Base:46: pdftk.o] Error 1
builder for ‘/nix/store/z70mv5nav4gbgs728mk9hcb4z8calc72-pdftk-2.02.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/wmzspjq2svil85hdpaw4nax8gchzjpq2-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8dfqzg8jk0mnq08j24gx5nv3b9y9cn42-nixos-system-subi-18.03pre124626.a1a3aeaa8f8.drv’: 1 dependencies couldn't be built
```
### Steps to reproduce

Switch to unstable small and add pdftk to your list of installed packages.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03pre124007.4fe3297686b (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos-18.03pre124626.a1a3aeaa8f8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33509
