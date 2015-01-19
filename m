From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add openjdk8
Date: Mon, 19 Jan 2015 12:41:02 +0000
Message-ID: <5833.c70486896@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833#issuecomment-70486896
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw build fails:

```
source root is jdk8u-jdk8u25-b18
patching sources
applying patch /nix/store/2x6v46j158y86yhpzwhywjc0x7wgn84p-fix-java-home.patch
patching file hotspot/src/os/linux/vm/os_linux.cpp
Hunk #1 succeeded at 2300 with fuzz 2 (offset -58 lines).
applying patch /nix/store/b0vwvn37nmjdhlbr7zwv27vfjzwnh28q-read-truststore-from-env-jdk8.patch
patching file jdk/src/share/classes/sun/security/ssl/TrustManagerFactoryImpl.java
applying patch /nix/store/6k8nwds7ycliaq0yf242gnrrb199p980-currency-date-range-jdk8.patch
patching file jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
configuring
configure flags: --prefix=/nix/store/p2d4l3ga1alph3v0m80bmzrhmx9rz2xa-openjdk-8u25b18 --with-freetype=/nix/store/74lfjnmp1iighl17d44pyqnvk2d0nrw0-freetype-2.5.4 --with-override-langtools=../langtools-jdk8u25-b18 --with-override-hotspot=../hotspot-jdk8u25-b18 --with-override-corba=../corba-jdk8u25-b18 --with-override-jdk=../jdk-jdk8u25-b18 --with-override-jaxws=../jaxws-jdk8u25-b18 --with-override-jaxp=../jaxp-jdk8u25-b18 --with-override-nashorn=../nashorn-jdk8u25-b18 --with-boot-jdk=/nix/store/30fq1x2h11qjdyjh4r9z6ckbsgdds8xf-openjdk-7u65b32/lib/openjdk/ --with-update-version=25 --with-build-number=b18 --with-milestone=fcs 
/nix/store/frmyf8fdq5xhm035mr87wn6kj0c278g7-stdenv/setup: ./configure: /bin/bash: bad interpreter: No such file or directory
builder for ‘/nix/store/7mzgw3g2vz497rfgpkwcrjc9aw8mk3jh-openjdk-8u25b18.drv’ failed with exit code 126
error: build of ‘/nix/store/7mzgw3g2vz497rfgpkwcrjc9aw8mk3jh-openjdk-8u25b18.drv’ failed
```

You should enable chroot builds :)
