From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv3: pkg-config has a bogus path
Date: Tue, 27 Feb 2018 17:04:25 +0000
Message-ID: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `.pc` file I get with opencv3 (opencv-3.4.0) on darwin begins like so,

```
# Package Information for pkg-config

prefix=/nix/store/q7chwknawcpzi427hqnhgk44r3qr26b0-opencv-3.4.0
exec_prefix=${prefix}
libdir=${exec_prefix}//nix/store/q7chwknawcpzi427hqnhgk44r3qr26b0-opencv-3.4.0/lib
includedir_old=${prefix}/include/opencv
includedir_new=${prefix}/include
```

This results in a non-existent `libdir` and so a warning during linking if the `pkg-config` flags get pulled into a build.

### Steps to reproduce

Build opencv3 on darwin.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
- system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-18.03pre124071.310ad4345bb"`
 - nixpkgs: `/Users/acowley/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35886
