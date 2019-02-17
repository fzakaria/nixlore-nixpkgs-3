From: "karljs" <karljs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -p agda` fails
Date: Sun, 17 Feb 2019 20:24:15 +0000
Message-ID: <55964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55964
X-GitHub-Login: karljs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opening a nix-shell with the agda package fails.

### Steps to reproduce

`nix-shell -p agda`

## Technical details

The error message is:

```
error: while evaluating the attribute 'buildInputs' of the derivation 'shell' at /nix/store/w8cnxvdyd3ngwn71pb1vdpiz3vj2xhv0-nixpkgs-19.03pre169106.1a88aa9e0cd/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
cannot coerce a set to a string, at /nix/store/w8cnxvdyd3ngwn71pb1vdpiz3vj2xhv0-nixpkgs-19.03pre169106.1a88aa9e0cd/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.7-200.fc29.x86_64, Fedora, 29 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(karl): `"nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/home/karl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55964
