From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Fri, 29 Sep 2017 20:24:08 +0000
Message-ID: <29715.c333229974@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-333229974
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah... forgot that Darwin has Mach executables, not ELF... we don't have a patchMach, do we?

Anyhow @vcunat your patch works: gcj builds fine on Darwin

pdftk still fails with the same issue that I mentioned above:

> I attempted to build Pdftk on Darwin, but it's failing due to it being unable to find ecj1 and gcjh.

    gcj -fsource=1.3 -O2 --encoding=UTF-8 --classpath="/usr/share/java/libgcj.jar:/private/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." -C pdftk/org/bouncycastle/crypto/DataLengthException.java
    gcj: error trying to exec 'ecj1': execvp: No such file or directory
    make[1]: [Makefile:44: pdftk/org/bouncycastle/crypto/DataLengthException.class] Error 1 (ignored)
    gcjh -force --classpath="/usr/share/java/libgcj.jar:/private/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." pdftk/org/bouncycastle/crypto/DataLengthException
    /nix/store/5j8r4n35rzbwg95ayrfwn5ir07c1v6f6-bash-4.4-p12/bin/bash: gcjh: command not found
    make[1]: [Makefile:47: pdftk/org/bouncycastle/crypto/DataLengthException.h] Error 127 (ignored)
    gjar -cf java_lib.jar pdftk/com/lowagie/*/*/*/*.class pdftk/com/lowagie/*/*/*.class pdftk/com/lowagie/*/*.class pdftk/org/bouncycastle/*/*.class pdftk/org/bouncycastle/*/*/*.class pdftk/com/lowagie/text/pdf/fonts/Times-BoldItalic.afm pdftk/com/lowagie/text/pdf/fonts/ZapfDingbats.afm pdftk/com/lowagie/text/pdf/fonts/Times-Italic.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica.afm pdftk/com/lowagie/text/pdf/fonts/Courier-BoldOblique.afm pdftk/com/lowagie/text/pdf/fonts/Symbol.afm pdftk/com/lowagie/text/pdf/fonts/Courier-Oblique.afm pdftk/com/lowagie/text/pdf/fonts/Times-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Times-Roman.afm pdftk/com/lowagie/text/pdf/fonts/Courier-Bold.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica-BoldOblique.afm pdftk/com/lowagie/text/pdf/fonts/Courier.afm pdftk/com/lowagie/text/pdf/fonts/Helvetica-Oblique.afm
    /nix/store/5j8r4n35rzbwg95ayrfwn5ir07c1v6f6-bash-4.4-p12/bin/bash: gjar: command not found
    make[1]: [Makefile:51: java_lib.o] Error 127 (ignored)
    gcj -fsource=1.3 -O2 --encoding=UTF-8 --classpath="/usr/share/java/libgcj.jar:/private/tmp/nix-build-pdftk-2.02.drv-0/pdftk-2.02-dist/java:." -c java_lib.jar
    gcj: error: java_lib.jar: No such file or directory
    gcj: error: libgcj.spec: No such file or directory

I see that ecj should be handled in the gcc derivation, though when I tried to check the built derivation with the `-K` option last weekend, I couldn't find it... apparently we're also missing gjar
