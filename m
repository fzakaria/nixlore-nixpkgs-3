From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed build python3.7-protobuf
Date: Fri, 14 Dec 2018 18:13:56 +0000
Message-ID: <52090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52090
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi !
When I upgrade my Nixos on unstable channel, I can see a build error for python3.7-protobuf.
How can I debug this ? How can I known which packet should I debug ?

```
building '/nix/store/nbyscsxk3213z59zdk9n1xsgy9l5rpww-python3.7-protobuf-3.1.0.drv'...
unpacking sources
unpacking source archive /nix/store/1zdyl0cxaa8ha2v1zp75zzdjd6j99d0m-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/util/python/BUILD
patching sources
applying patch /nix/store/yagx7hvylnnjq7lxbcia0y5lq1r736w3-0a59054c30e4f0ba10f10acfc1d7f3814c63e1a7.patch
patching file google/protobuf/pyext/descriptor.cc
Hunk #1 succeeded at 55 (offset -1 lines).
patching file google/protobuf/pyext/descriptor_containers.cc
patching file google/protobuf/pyext/descriptor_pool.cc
Hunk #1 succeeded at 47 (offset -1 lines).
patching file google/protobuf/pyext/extension_dict.cc
Hunk #1 FAILED at 53.
1 out of 1 hunk FAILED -- saving rejects to file google/protobuf/pyext/extension_dict.cc.rej
patching file google/protobuf/pyext/message.cc
Hunk #1 succeeded at 82 (offset 3 lines).
Hunk #2 succeeded at 1425 (offset -104 lines).
builder for '/nix/store/nbyscsxk3213z59zdk9n1xsgy9l5rpww-python3.7-protobuf-3.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/hz90n4ljdj5fp9ahmnrx48r0vfzwvlf2-ola-0.10.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h7pnjrgabki06bmx3fqkbh3274z2bbkn-qlcplus-4.11.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rab62wb9swrh4r2zzfn4k37bww4zaxq8-hwdb.bin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5k6gsrap83fp4666pdqsjnl57vhpwb27-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cy64qap6bvvpk5cgvj0wkjfsyjrhsbi6-udev-rules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rwl5fmhnrdyriv6gapcka7a6a2q14plg-unit-systemd-udevd.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zbkciqhggrl8ld5b8rv9hqgs5km7g1m0-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5xhqmxyvz46p85kyc4vks0bmnhzhyl0-unit-polkit.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ljq272m4a7g8h8g1hhfyjpzz0061bdbm-unit-systemd-fsck-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dcn0w75wppi12mxz9pzs7fr7gm1sw1sb-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g7rlnald7d8hx6rxlg0qkq7pvzfzhclz-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lb3x8y9hk8ffa0hrfvln8mh5g89ss0fn-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7bgdam2dfa24szym7qfzdqmv5ygkkmq2-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wp81hbkv02izyckfj0fl9n0wifi90fwg-etc.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/bqc9rk5rqxqd19c6rlcydgrfh3b21g76-nixos-system-SENLPT-VIC01-19.03pre162639.e0a4d1083f5.drv': 2 dependencies couldn't be built
```

### Steps to reproduce
nixos-rebuild build --upgrade (with nixos unstable channel)


## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03.git.711907a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162639.e0a4d1083f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52090
