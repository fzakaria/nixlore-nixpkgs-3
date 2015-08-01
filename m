From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add eclipse plugins
Date: Sat, 01 Aug 2015 12:30:42 +0000
Message-ID: <9020.c126909160@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020#issuecomment-126909160
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing around with info from this link: http://stackoverflow.com/questions/23946703/eclipse-commandline-to-install-plugin-from-remote-zip (also works with local zip).

Basically:

```
/nix/store/6fir1p91y0nk6svpghyb6yzjyia2klvb-eclipse-cpp-4.4/bin/eclipse \
  -application org.eclipse.equinox.p2.director -noSplash \
  -repository file:///home/bfo/nixpkgs/ilg.gnuarmeclipse.repository-2.8.1-201504061754/ \
  -installIU ilg.gnuarmeclipse.packs.core
```

Issues:
- This installs into ~/.eclipse/org.eclipse.platform_4.4.0/plugins/. Need to find a way to install to arbitrary directory. -help reveals plenty of options, hopefully it already exist.
- Each "IU" must be specified on the command line. Need to find a way to install "everything". Possible hack: use -list operation to get all IUs and use shell to transform it into a comma-separated list for -installIU.

It's interesting to note that the -list operation on GNU ARM Eclipse reveals that some "IUs" are "jar" and some are not:

```
$ /nix/store/6fir1p91y0nk6svpghyb6yzjyia2klvb-eclipse-cpp-4.4/bin/eclipse -application org.eclipse.equinox.p2.director -noSplash -repository file:///home/bfo/nixpkgs/ilg.gnuarmeclipse.repository-2.8.1-201504061754/ -list
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=256m; support was removed in 8.0
201504061754.ilg.gnuarmeclipse.category=1.0.0.7X7s7icNPLHh8Ecy9dreSyo_r
ilg.gnuarmeclipse.codered=1.1.1.201504061754
ilg.gnuarmeclipse.codered.feature.group=1.1.1.201504061754
ilg.gnuarmeclipse.codered.feature.jar=1.1.1.201504061754
ilg.gnuarmeclipse.core=2.8.1.201504061754
ilg.gnuarmeclipse.debug.core=1.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag=2.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.jlink=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.jlink.feature.group=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.jlink.feature.jar=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.openocd=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.openocd.feature.group=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.openocd.feature.jar=3.2.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.qemu=1.1.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.qemu.feature.group=1.1.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.qemu.feature.jar=1.1.1.201504061754
ilg.gnuarmeclipse.debug.gdbjtag.restart=1.3.1.201504061754
ilg.gnuarmeclipse.debug.packs=1.1.1.201504061754
ilg.gnuarmeclipse.doc.user=1.1.1.201504061754
ilg.gnuarmeclipse.doc.user.feature.group=1.1.1.201504061754
ilg.gnuarmeclipse.doc.user.feature.jar=1.1.1.201504061754
ilg.gnuarmeclipse.managedbuild.cross=1.13.1.201504061754
ilg.gnuarmeclipse.managedbuild.cross.feature.group=1.13.1.201504061754
ilg.gnuarmeclipse.managedbuild.cross.feature.jar=1.13.1.201504061754
ilg.gnuarmeclipse.managedbuild.packs=1.2.2.201504061754
ilg.gnuarmeclipse.packs=1.2.3.201504061754
ilg.gnuarmeclipse.packs.core=1.1.2.201504061754
ilg.gnuarmeclipse.packs.data=1.1.3.201504061754
ilg.gnuarmeclipse.packs.feature.group=2.2.2.201504061754
ilg.gnuarmeclipse.packs.feature.jar=2.2.2.201504061754
ilg.gnuarmeclipse.packs.ui=1.2.1.201504061754
ilg.gnuarmeclipse.templates.core=2.4.1.201504061754
ilg.gnuarmeclipse.templates.cortexm=1.2.5.201504061754
ilg.gnuarmeclipse.templates.cortexm.feature.group=1.2.5.201504061754
ilg.gnuarmeclipse.templates.cortexm.feature.jar=1.2.5.201504061754
ilg.gnuarmeclipse.templates.freescale=2.2.5.201504061754
ilg.gnuarmeclipse.templates.freescale.feature.group=2.2.5.201504061754
ilg.gnuarmeclipse.templates.freescale.feature.jar=2.2.5.201504061754
ilg.gnuarmeclipse.templates.freescale.pe=1.2.1.201504061754
ilg.gnuarmeclipse.templates.stm=2.2.5.201504061754
ilg.gnuarmeclipse.templates.stm.feature.group=2.2.5.201504061754
ilg.gnuarmeclipse.templates.stm.feature.jar=2.2.5.201504061754
Operation completed in 57 ms.
```

In particular, the troublesome ilg.gnuarmeclipse.templates.core from my previous message, is not listed as a a "jar". Playing around with installing these IUs, I found that Installing a "jar" thing leaves plugins/NAME.jar, installing a non-jar thing leaves plugins/NAME/ (directory).

Inspecting the jar/non-jar state of IUs might be a way forward, although it feels hackish. If we can make eclipse install the plugin itself, into an arbitrary directory, I think that'd be the best.
