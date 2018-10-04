From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.wrappers should check if file exists
Date: Thu, 04 Oct 2018 02:25:22 +0000
Message-ID: <47839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47839
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The suid wrappers configured via ```security.wrappers``` are not checking if a referenced file exists which leads to:

```
$ kcheckpass
kcheckpass: cannot run `/nix/store/gdfndzkmz221lnhfkfa1z7c2mdr0yqc7-plasma-workspace-5.13.5-bin/lib/libexec/kcheckpass': No such file or directory
```

For the case above, it's fixed in #47838 but we really should ```assert``` on file presence.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03.git.1e7c1a82c6cM (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-18.03pre121670.4cbbecc85db"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47839
