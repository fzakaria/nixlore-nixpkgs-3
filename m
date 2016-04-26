From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple outputs for openssl
Date: Tue, 26 Apr 2016 16:54:19 +0000
Message-ID: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to fix `siege` package and found, that `out` and `dev` outputs for `openssl` are ... strange.

```
$ du -a /nix/store/*openssl-1.0.2g{,-dev}/lib
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libnuron.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libchil.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/lib4758cca.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libgmp.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libpadlock.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libcswift.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libaep.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libubsec.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libgost.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libatalla.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libsureware.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines/libcapi.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/engines
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/libcrypto.so.1.0.0
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/libssl.so.1.0.0
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/pkgconfig/openssl.pc
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/pkgconfig/libcrypto.pc
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/pkgconfig/libssl.pc
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/pkgconfig
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/libssl.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib/libcrypto.so
/nix/store/cd50ncj52230kmv6sbxhf9ybs7s6m3cq-openssl-1.0.2g/lib

/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib/pkgconfig/openssl.pc
/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib/pkgconfig/libcrypto.pc
/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib/pkgconfig/libssl.pc
/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib/pkgconfig
/nix/store/15qighn2am7p580xwxdaqdmvhdf86x5l-openssl-1.0.2g-dev/lib
```

So, `out` has all the .so files, but `dev` doesn't. How's that?

Specifically `siege` requires .so files and includes, so .so files must be present in `dev` output

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15011
