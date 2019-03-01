From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnutar in the stdenv links against impure frameworks on darwin
Date: Fri, 01 Mar 2019 19:52:32 +0000
Message-ID: <56591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56591
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In sandbox mode on Darwin, unpacking sources with `tar` gives the following error:

```
unpacking sources
unpacking source archive /nix/store/13ajwrwf4jwnfmki5xdhcyqi7xih6cd2-readline-7.0.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/64v13d0ggyw7gy0aym562xnrcvg97vs5-gnutar-1.31/bin/tar
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/qi0rhf1l808n0aqrmlfqbkniyys838dq-stdenv-darwin/setup: line 842: 91524 Abort trap: 6           tar xf "$fn"
```

### Steps to reproduce

Build any package in the sandbox, e.g:

```
% nix-shell -p curl
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(smaret): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/store/p7z0k1cpakbsz71qsjxv8k7scd7ba324-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56591
