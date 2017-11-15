From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 01:43:43 +0000
Message-ID: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installation for *google-cloud-sdk-177.0.0* fails with **assertion failed at xx/pkgs/os-specific/linux/systemd/default.nix:9:1**

I've used this sdk version 161.0.0 until today.

```
$ nix-env -i google-cloud-sdk --show-trace
installing ‘google-cloud-sdk-177.0.0’
error: while evaluating the attribute ‘installPhase’ of the derivation ‘google-cloud-sdk-177.0.0’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘makeSearchPath’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/strings.nix:84:28, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/tools/admin/google-cloud-sdk/default.nix:6:16:
while evaluating anonymous function at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/strings.nix:85:32, called from undefined position:
while evaluating the attribute ‘postPatch’ of the derivation ‘google-compute-engine-20170914’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘__sandboxProfile’ of the derivation ‘python2.7-python-systemd-234’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘unique’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/lists.nix:455:12, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:127:75:
while evaluating ‘concatMap’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/lists.nix:102:18, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:81:13:
while evaluating anonymous function at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:81:28, called from undefined position:
while evaluating ‘getOutput’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/attrsets.nix:450:23, called from undefined position:
while evaluating anonymous function at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:63:15, called from undefined position:
while evaluating the attribute ‘systemd’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/top-level/all-packages.nix:13030:3:
while evaluating ‘callPackageWith’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/customisation.nix:113:35, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/top-level/all-packages.nix:13030:13:
while evaluating ‘makeOverridable’ at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/customisation.nix:72:24, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:1:1, called from /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/lib/customisation.nix:74:12:
assertion failed at /nix/store/qmv6v2l87mmzsdcvnqqwi3lys821gchm-nixpkgs-18.03pre120393.eac38d0b1e/nixpkgs/pkgs/os-specific/linux/systemd/default.nix:9:1
```

### Steps to reproduce

1. `nix-channel --update`
2. `nix-env -i google-cloud-sdk --show-trace`

## Technical details

System: macOS 10.13.1
Nix version: 1.11.15
Nixpkgs version: 18.03pre116369.14cbeaa892
Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31679
