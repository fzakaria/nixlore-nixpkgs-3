From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sat, 10 Dec 2016 16:51:06 +0000
Message-ID: <21011.c266221830@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266221830
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looks like your system's config contains some nasty overrides. I tried to build xen from your system's channel and it starts building ok:
```
$ NIX_PATH=nixpkgs=https://d3g5gsiof5omrk.cloudfront.net/nixos/16.09/nixos-16.09.1229.f52eaf4/nixexprs.tar.xz nix-shell '<nixpkgs>' -A xen_4_5
$ unpackPhase
unpacking source archive /nix/store/kl47mr510mp2fdp1z0b19ym3q07bxv08-xen-4.5.5.tar.gz
source root is xen-4.5.5
setting SOURCE_DATE_EPOCH to timestamp 1474351164 of file xen-4.5.5/xen/xsm/xsm_policy.c
$ patchPhase
...
$ configurePhase
...
mkdir: cannot create directory ‘wget’: File exists
configure flags: --prefix=/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5 --prefix=/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5 --disable-stubdom
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
Will build the following subsystems:
  xen
  tools
  docs
configure: creating ./config.status
config.status: creating config/Toplevel.mk
config.status: creating config/Paths.mk
=== configuring in tools (/tmp/xen-4.5.5/tools)
configure: running /nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash ./configure --disable-option-checking '--prefix=/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5'  '--disable-stubdom'
--cache-file=/dev/null --srcdir=.
...
```
don't you have something in `packageOverrides` btw?
