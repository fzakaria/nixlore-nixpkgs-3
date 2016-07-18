From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: build failure
Date: Mon, 18 Jul 2016 22:57:07 +0000
Message-ID: <17089.c233483860@nixpkgs.nixlore.dev>
In-Reply-To: <17089@nixpkgs.nixlore.dev>
References: <17089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17089#issuecomment-233483860
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At latest nixpkgs-unstable the error log is different, so I'm not sure bisect shows correct result.

```
rasen@Larry nixpkgs(nixpkgs-unstable|✔) % nix-build -A calibre
these derivations will be built:
  /nix/store/cdq0blq97933sqswc7nhfk9h0nsmxikz-python2.7-PyQt-5.5.1.drv
  /nix/store/0jdy32xh2c2i7dn27ai5irrnlh1rqz3i-calibre-2.58.0.drv
building path(s) ‘/nix/store/nnss4y3wqgdqxzkr8r9nix108pkkllz4-python2.7-PyQt-5.5.1’
unpacking sources
unpacking source archive /nix/store/c962n5b434y99k11rmmp4vg96nwp5kkl-PyQt-gpl-5.5.1.tar.gz
source root is PyQt-gpl-5.5.1
setting SOURCE_DATE_EPOCH to timestamp 1445773362 of file PyQt-gpl-5.5.1/doc/html/signals_slots.html
patching sources
configuring
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/share:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/share/doc:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/share/doc/dbus-python:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib/pkgconfig:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib/python2.7:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib/python2.7/site-packages:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib/python2.7/site-packages/dbus:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/lib/python2.7/site-packages/dbus/mainloop:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/include:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/include/dbus-1.0:
/nix/store/zwnvfqnrw11miv7h5az8rcbnqwmdzwrb-dbus-python-1.2.4/include/dbus-1.0/dbus:
Error: Failed to determine the detail of your Qt installation. Try again using
the --verbose flag to see more detail about the problem.
Querying qmake about your Qt installation...
Determining the details of your Qt installation...
/nix/store/517s8rgjl7yda8s3kfzlxnp0zapsix13-qtbase-5.5.1-dev/bin/qmake -o qtdetail.mk qtdetail.pro
Could not find qmake configuration file linux-g++.
Error processing project file: qtdetail.pro
builder for ‘/nix/store/cdq0blq97933sqswc7nhfk9h0nsmxikz-python2.7-PyQt-5.5.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/0jdy32xh2c2i7dn27ai5irrnlh1rqz3i-calibre-2.58.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0jdy32xh2c2i7dn27ai5irrnlh1rqz3i-calibre-2.58.0.drv’ failed
```
