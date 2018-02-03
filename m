From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-filters seem to be configured incorrectly
Date: Sat, 03 Feb 2018 00:23:44 +0000
Message-ID: <34543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Configuration summary shows several incorrect paths:

```
Environment settings:
	CFLAGS:          -g -O2 -Wall -std=gnu11 -D_GNU_SOURCE
	CXXFLAGS:        -g -O2 -Wall  -D_GNU_SOURCE
	LDFLAGS:
Build configuration:
	cups-config:     system
	font directory:  /nix/store/za2vchb2m76r21q2wshsbyv2wja38b66-cups-filters-1.20.0/etc/fonts/conf.d
	foomatic:        yes
	init directory:
	cups dom socket: /nix/store/za2vchb2m76r21q2wshsbyv2wja38b66-cups-filters-1.20.0/var/run/cups/cups.sock
	poppler:         yes
	ghostscript:     yes
	gs-path:         system
	mutool:          yes
	mutool-path:     system
	ippfind-path:    system
	imagefilters:    yes
	jpeg:            yes
	pdftocairo-path: system
	pdftops:         pdftops
	pdftops-path:    /nix/store/kdw74f3b8g20vc3m7kwlnd56170prjjz-poppler-utils-0.62.0/bin/pdftops
	png:             yes
	php:             no
	php-config:      system
	shell:           /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash
	test-font:       /path-does-not-exist
	tiff:            yes
	avahi:           yes
	dbus:            yes
	browsing:        dnssd cups
	werror:          no
	braille:	 yes
	braille tables:  /usr/share/liblouis/tables
	driverless:      yes
	apple-raster:    rastertopdf
	pclm:            yes
	driverless auto-setup: no
	ijs:             no
	opvp:            no
```

liblouis tables can probably be easily corrected, not sure what to do about cups dom socket and font directory.

## Technical details
nixpkgs: c70c9649eaca0409b7104a02193cd81ee8e5103a

cc @layus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34543
