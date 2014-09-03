From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Wed, 03 Sep 2014 17:05:38 +0000
Message-ID: <3923.c54330179@nixpkgs.nixlore.dev>
In-Reply-To: <3923@nixpkgs.nixlore.dev>
References: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923#issuecomment-54330179
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the weird thing is that the directory pointed to by the RPATH doesn't even exist... so it can't depend on any libraries there. The output of "readelf -d" applied to the same library in icedtea-2.4.8 (the previously working version) is identical, except for this extra path.

Wasn't Nix supposed to call "patchelf --shrink-rpath", and wasn't this supposed to eliminate RPATH dependencies that are not necessary?

Well, investigating a bit further, I just noticed that the fixup phase appears to be applied only to the JDK output, but not the JRE output:

```
post-installation fixup
patching ELF executables and libraries
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javah
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jcmd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jarsigner
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jar
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/native2ascii
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstack
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jmap
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/extcheck
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jinfo
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/wsimport
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javadoc
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jhat
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/schemagen
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jrunscript
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javap
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/wsgen
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/serialver
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/xjc
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/rmic
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/idlj
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javac
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jdb
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/appletviewer
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java-rmi.cgi
not an ELF executable
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jps
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jconsole
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstatd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jsadebugd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/apt
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstat
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/jexec
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/amd64/jli/libjli.so
gzipping man pages
stripping (with flags -S) in  /nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib  /nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/bin 
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/THIRD_PARTY_README: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/meta-index: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/sunpkcs11.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/localedata.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/dnsns.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/zipfs.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/jre/lib/ext/sunjce_provider.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java-rmi.cgi: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/LICENSE: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/ct.sym: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/jconsole.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/ir.idl: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/dt.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/sa-jdi.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/tools.jar: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/orb.idl: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/ASSEMBLY_EXCEPTION: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/src.zip: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/release: File format not recognized
strip:/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/gdk-pixbuf-loaders-2.0/icedtea7-2.5.2/loaders.cache: File format not recognized
patching ELF executables and libraries
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javah
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jcmd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jarsigner
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jar
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/native2ascii
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstack
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jmap
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/extcheck
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jinfo
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/wsimport
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javadoc
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jhat
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/schemagen
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jrunscript
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javap
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/wsgen
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/serialver
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/xjc
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/rmic
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/idlj
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/javac
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jdb
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/appletviewer
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java-rmi.cgi
not an ELF executable
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jps
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jconsole
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstatd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jsadebugd
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/apt
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/jstat
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/jexec
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/lib/amd64/jli/libjli.so
patching script interpreter paths
/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2/lib/icedtea/bin/java-rmi.cgi: interpreter directive changed from "/bin/sh" to "/nix/store/q5wfq0i6w4p6a7155p4hia6p3n8rk7aq-bash-4.2-p47/bin/sh  "
cycle detected in the references of `/nix/store/kqxpm2hyfq4a2k07ahb8wpmfxj8131gm-icedtea7-2.5.2'
note: keeping build directory `/tmp/nix-build-icedtea7-2.5.2.drv-1'
cannot build derivation `/nix/store/0xsrmzlmx26f35qfdddvczi7zc060z64-env-java.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/zdvhvjhqb8iq8hz7dmi661n4p6i40yp1-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/7q4nf59jxi985j47mkfp3y62ynyn71j4-nixos-14.10.git.b1260a1.drv': 1 dependencies couldn't be built
error: build of `/nix/store/7q4nf59jxi985j47mkfp3y62ynyn71j4-nixos-14.10.git.b1260a1.drv' failed
```

Do you know why this might be happening?
