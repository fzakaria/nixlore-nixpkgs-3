From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nix-env_-qas_fails_with_"error:_attribute_=E2=80=98glibc?= =?utf-8?q?=E2=80=99_missing"?=
Date: Mon, 12 Mar 2018 07:18:13 +0000
Message-ID: <36848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36848
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-env -qas 
error: attribute ‘glibc’ missing, at /nix/store/4svfi53kwcw06rww6bagxzm1fx2rnd01-nixpkgs-18.03pre130569.7a04c2ca296/nixpkgs/pkgs/applications/audio/baudline/default.nix:39:27
```

```
$ nix-env -qas --show-trace
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘chatzilla-0.9.92’ at /nix/store/4svfi53kwcw06rww6bagxzm1fx2rnd01-nixpkgs-18.03pre130569.7a04c2ca296/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘preConfigure’ of the derivation ‘firefox-unwrapped-58.0.2’ at /nix/store/4svfi53kwcw06rww6bagxzm1fx2rnd01-nixpkgs-18.03pre130569.7a04c2ca296/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating the attribute ‘cc.cc.gcc’ at /nix/store/4svfi53kwcw06rww6bagxzm1fx2rnd01-nixpkgs-18.03pre130569.7a04c2ca296/nixpkgs/pkgs/build-support/cc-wrapper/default.nix:81:10:
attribute ‘gcc’ missing, at /nix/store/4svfi53kwcw06rww6bagxzm1fx2rnd01-nixpkgs-18.03pre130569.7a04c2ca296/nixpkgs/pkgs/applications/networking/browsers/firefox/common.nix:66:51
```

### Steps to reproduce

Run `nix-env -qas`.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(tomc): `"nixpkgs-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/Users/tomc/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36848
