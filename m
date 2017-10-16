From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput fails to build on Nixos Unstable Small
Date: Mon, 16 Oct 2017 07:17:55 +0000
Message-ID: <30460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30460
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libinput fails to build on Nixos Unstable Small.

### Steps to reproduce
```
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/hostid' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/hostid'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/hostname' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/hostname'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/httpd' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/httpd'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/hush' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/hush'
Warning: You are using 'ANSI_X3.4-1968' which is not a Unicode-compatible locale.
You might see errors if you use UTF-8 strings as filenames, as strings, or as file contents.
Please switch to a UTF-8 locale for your platform.
The Meson build system
Version: 0.43.0
Source dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3
Build dir: /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build
Build type: native build

Meson encountered an error in file meson_options.txt, line 1, column 0:
Invalid kwargs for option "udev-dir": "default"

A full log can be found at /tmp/nix-build-libinput-1.8.3.drv-0/libinput-1.8.3/build/meson-logs/meson-log.txt
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/hwclock' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/hwclock'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/i2cdetect' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/i2cdetect'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/i2cdump' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/i2cdump'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/i2cget' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/i2cget'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/i2cset' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/i2cset'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/id' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/id'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/ifconfig' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/ifconfig'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/ifdown' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/ifdown'
'/nix/store/x3cibb6mbdr0n6bigj4vna6nsb9cfsq7-busybox-1.27.2/sbin/ifenslave' -> '/nix/store/2mq96i1jsl0463hcxgkgbknfsyw3h802-extra-utils/bin/ifenslave'
builder for ‘/nix/store/4dpjnpig1f8pqv7xf2vz4ahj7ir68q8v-libinput-1.8.3.drv’ failed with exit code 1
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre117886.874a3c033c (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre117972.7bf191337e"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30460
