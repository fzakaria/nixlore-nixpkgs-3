From: "cdyson37" <cdyson37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv cannot be built with keepDebugInfo
Date: Wed, 17 Jul 2019 08:09:35 +0000
Message-ID: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980
X-GitHub-Login: cdyson37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to build `keepDebugInfo stdenv` fails as the derivation refers to forbidden paths. Additionally building glibc this way results in a warning (easily worked around).

### Steps to reproduce
`default.nix`:
```
with import <nixpkgs>
{
  overlays = [
    (self: super: {
      stdenv = super.keepDebugInfo super.stdenv;
      glibc = super.glibc.overrideAttrs (o: {
        preConfigure = o.preConfigure + ''
          export CFLAGS="-Wno-error=maybe-uninitialized $CFLAGS"
        '';
      });
    })
  ];
};
stdenv
```
Then
```
$ nix-build
(Much output when run the first time, then)
these derivations will be built:
  /nix/store/phdndsx0drab3jm06jyp8vgjpqs88zw1-stdenv-linux.drv
building '/nix/store/phdndsx0drab3jm06jyp8vgjpqs88zw1-stdenv-linux.drv'...
output '/nix/store/2dlzy6qmjhqgfpisxw85826lq5lw8lj2-stdenv-linux' is not allowed to refer to the following paths:
  /nix/store/6hsapbxi93cpl7j89fv1alg44ny90yml-zlib-1.2.11-dev
  /nix/store/bc6291w9bmkrk74jx4m1axsjf4r1kyjb-pcre-8.42-dev
  /nix/store/k1k15mydvd1mk8vhjhrczlf9jrxl5i4f-acl-2.2.53-bin
  /nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox
  /nix/store/lhf18az81s6ahsvc9wagxg2l6xqzlky1-gmp-6.1.2
  /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools
  /nix/store/nsik7zy48r50q1sfvvx77lq764f8z6fa-pcre-8.42-bin
  /nix/store/rprgmprkwn094z5m7aggqikm9ajdigd6-attr-2.4.48-bin
  /nix/store/siddhzdzfl9z5dzch8zm4mfqfs7f7sll-gmp-6.1.2-dev
  /nix/store/wsvlbwxk1plak9x2sbhzi433s62nkb14-acl-2.2.53-dev
  /nix/store/wvycsl2d6fx0n0aha3gpzlywxgz30mqz-attr-2.4.48-dev
error: build of '/nix/store/phdndsx0drab3jm06jyp8vgjpqs88zw1-stdenv-linux.drv' failed
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.12.1.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(dyson): `"nixpkgs-19.03.172807.b2ec3b6db2b, nixos-19.03-19.03"`
 - nixpkgs: `/home/dyson/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64980
