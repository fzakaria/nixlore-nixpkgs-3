From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils: cp does not support xattrs
Date: Wed, 04 Jan 2017 16:23:33 +0000
Message-ID: <21649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21649
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to copy a file with extended attributes, the attributes don't get copied.
When forcing `cp` to copy the attributes, it reports:
`cp: cannot preserve extended attributes, cp is built without xattr support`

### Steps to reproduce
`cp --preserve=xattr src dst`


## Technical details

The issue was probably introduced with multiple outputs support. Previously, `coreutils` would find `attr` libs&headers while building, propagated through `acl`. But now, only the libs propagate and not `.dev`, so `coreutils` can't find the header and disables `xattr` support. Not sure if coreutils should just list `attr` as a `buildInput` (when `acl` is) or if `attr` should somehow signal that its `.dev` output should propagate too.

* System: `nixos 16.09.1272.81428dd (Flounder)`
* Nix version: `nix-env (Nix) 1.11.4`
* Nixpkgs version: `16.09.1272.81428dd`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21649
