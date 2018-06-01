From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining GNOME packages to meson
Date: Fri, 01 Jun 2018 19:58:20 +0000
Message-ID: <32803.c393992972@nixpkgs.nixlore.dev>
In-Reply-To: <32803@nixpkgs.nixlore.dev>
References: <32803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32803#issuecomment-393992972
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most Mason-able GNOME packages (including `gnome3.gtk`) have this one build error:
```
building '/nix/store/drvand8lzj2smwvbz4nb0jhirrq204yb-grilo-0.3.4.drv'...
unpacking sources
unpacking source archive /nix/store/dxf5khhs9yybqg02pffaxxpl9nx9qp32-grilo-0.3.4.tar.xz
source root is grilo-0.3.4
setting SOURCE_DATE_EPOCH to timestamp 1503589772 of file grilo-0.3.4/AUTHORS
patching sources
configuring
meson flags: --buildtype=release         --libdir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/lib --libexecdir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/libexec         --bindir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/bin --sbindir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/sbin         --includedir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/include         --mandir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/share/man --infodir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/share/info         --localedir=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4/share/locale         --prefix=/nix/store/cwjw59ivvx4x73cc3ca1sswlbzn1s8y8-grilo-0.3.4
Error during basic setup:

Neither directory contains a build file meson.build.
builder for '/nix/store/drvand8lzj2smwvbz4nb0jhirrq204yb-grilo-0.3.4.drv' failed with exit code 1
```
