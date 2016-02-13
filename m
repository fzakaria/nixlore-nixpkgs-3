From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rethink CI
Date: Sat, 13 Feb 2016 13:55:02 +0000
Message-ID: <12968.c183669749@nixpkgs.nixlore.dev>
In-Reply-To: <12968@nixpkgs.nixlore.dev>
References: <12968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12968#issuecomment-183669749
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an example see https://github.com/NixOS/nixpkgs/pull/12572 and https://travis-ci.org/NixOS/nixpkgs/builds/108796758. I changed three packages (marathon mesos and spark) but had to build:

```
  /nix/store/av8qaha21nmdlhri0qk7ri898iymmq62-systemd-229.drv
  /nix/store/s446q13pkzghvkxrg01mmavzd3mnsa2x-dbus-libs-1.8.20.drv
  /nix/store/c5vdra03ypx262nqw467zhzrql3plbr7-avahi-0.6.31.drv
  /nix/store/m4gy4zsm1z5h8rh93cb8s0zxl2m98j1n-libusb-1.0.19.drv
  /nix/store/8x9xv7m7hlayrfyrm03h9r8s84gv24sf-cups-2.0.4.drv
  /nix/store/527qzkrham0cz4pjbhk8fgrrni1vzx23-nss-3.22.tar.gz.drv
  /nix/store/9jy20hjrl5dyl6a1w8dpvad9pf8a1n8z-nss-cacert-3.22.drv
  /nix/store/9h1wdmi5q18k44fdbc3ixdr08rywm07i-openjdk-8u76b00.drv
  /nix/store/b9xwwi2yhr6qg07xqlmmr749l3dwdnrc-mesos-0.26.0.tar.gz.drv
  /nix/store/gxrjlxnxvdnib57r427a2sj0fn8j0gdy-apache-maven-3.3.9.drv
  /nix/store/8sq6rj59f73wspc21qylbap4hfb6mw0a-mesos-0.26.0.drv
  /nix/store/4ly39pnracrkq3hn2sybqpqar13pv4j9-marathon-0.14.1.drv
  /nix/store/am1q7jpfcws9wj2687mybvcahjlmqfdg-spark-1.4.0.drv
```

This build actually got to start building Mesos before being killed but most of the time was spent compiling dependencies that have already been tested. I have had builds at other times that didn't even get to Mesos.
