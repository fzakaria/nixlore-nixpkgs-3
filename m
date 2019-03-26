From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc missing: How to use releaseTools.debBuild?
Date: Tue, 26 Mar 2019 15:48:18 +0000
Message-ID: <58379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58379
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build a debian package out of a nix package. I have:

```nix
let
  pkgs = (import ./default.nix);
  vm   = pkgs.vmTools.diskImageFuns.debian8x86_64 {};
  args = {
    diskImage = vm;
     src  = pkgs.vim;
   };
in
pkgs.releaseTools.debBuild args
```

but I get:

`error: value is a function while a set was expected, at /home/user/nixpkgs/vimdeb.nix:11:2`

I feel that documentation is missing on how to properly use that function (also same for `releaseTools.rpmBuild`.

### Steps to reproduce

Save the above expression as `vimdeb.nix` and call it with `nix-build ./vimdeb.nix`

## Technical details


 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(user): `"nixpkgs-19.09pre173445.796a8764ab8"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`


---

Also: Can someone help me building direct and transitive dependencies from nixpkgs package expressions as deb or rpm packages?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58379
