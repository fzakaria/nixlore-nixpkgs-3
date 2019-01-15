From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profanity: build is broken on nixos-unstable
Date: Tue, 15 Jan 2019 16:25:11 +0000
Message-ID: <53993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53993
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`git bisect` tells it is broken since 0a2caa41fe0da9e5c36f47994594650f00e1d111.

Log:

```
…
autoreconf: Leaving directory `.'
configuring
fixing libtool script ./build-aux/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/11gfbbzg66xqbi6s31qk5r7hsp7pam6a-profanity-0.5.1 --enable-c-plugins --enable-otr --enable-notifications --enable-icons --enable-pgp --enable-python-plugins
checking for a BSD-compatible install... /nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking for gcc... gcc
checking whether the C compiler works... no
configure: error: in `/build/source':
configure: error: C compiler cannot create executables
See `config.log' for more details
builder for '/nix/store/w85pc9za5gldp3fbzqmw9gnc5b1rqgs9-profanity-0.5.1.drv' failed with exit code 77
error: build of '/nix/store/w85pc9za5gldp3fbzqmw9gnc5b1rqgs9-profanity-0.5.1.drv' failed
```

### Steps to reproduce

`nix build nixpkgs.profanity` on master

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(justin): `"nixos-hardware, nixos-unstable-19.03pre166308.626233eee6e, nixos-18.03-18.03.133311.5d19e3e78fb"`
 - channels(root): `"nixos-hardware"`
 - nixpkgs: `/home/justin/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53993
