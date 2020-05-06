From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_apt-cacher-ng:_3.2_=E2=86=92_3.5?=
Date: Wed, 06 May 2020 20:43:56 +0000
Message-ID: <87119.r406972022@nixpkgs.nixlore.dev>
In-Reply-To: <87119@nixpkgs.nixlore.dev>
References: <87119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87119#pullrequestreview-406972022
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with config:
ForeGround: 1
CacheDir: /tmp
LogDir: /tmp
PidFile: /tmp/apt-cacher-ng.pid
ExTreshold: 90000
CAfile: /etc/ssl/certs/ca-bundle.crt

Port: 9800
BindAddress: 127.0.0.1

# defaults:
Remap-debrep: file:deb_mirror*.gz /debian ; file:backends_debian
Remap-uburep: file:ubuntu_mirrors /ubuntu ; file:backends_ubuntu
Remap-debvol: file:debvol_mirror*.gz /debian-volatile ; file:backends_debvol
Remap-cygwin: file:cygwin_mirrors /cygwin
Remap-sfnet:  file:sfnet_mirrors
Remap-alxrep: file:archlx_mirrors /archlinux
Remap-fedora: file:fedora_mirrors
Remap-epel:   file:epel_mirrors
Remap-slrep:  file:sl_mirrors # Scientific Linux
Remap-gentoo: file:gentoo_mirrors.gz /gentoo ; file:backends_gentoo

ReportPage: acng-report.html
SupportDir: /nix/store/8rg177n6h3hsgh9ni2c5a40kmccibmd9-apt-cacher-ng-3.5/lib/apt-cacher-ng
LocalDirs: acng-doc /nix/store/8rg177n6h3hsgh9ni2c5a40kmccibmd9-apt-cacher-ng-3.5/share/doc/apt-cacher-ng
```

boots up, everything seems to work

Reviewed-by: makefu <makefu@users.noreply.github.com>
