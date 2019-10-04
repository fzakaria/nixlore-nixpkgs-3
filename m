From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install next package in i686 nixos
Date: Fri, 04 Oct 2019 00:31:56 +0000
Message-ID: <70360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70360
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to install/pin the next browser package from master in my i686 nixos it won't install. 

1. adding:
```
    (let newpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz)	{};
    in
      newpkgs.next
    )
```
to my configuration.nix

2. run nixos-rebuild switch:

> error: Package ‘next-1.3.1’ in /nix/store/yzp6fbwsrklmy433icw1zc4kasgprd84-source/pkgs/applications/
> networking/browsers/next/default.nix:74 is not supported on ‘i686-linux’, refusing to evaluate.    
> 
> a) For `nixos-rebuild` you can set
>   { nixpkgs.config.allowUnsupportedSystem = true; }
> in configuration.nix to override this.

3. I add this line to my config, but nothing changes, same message.

**Metadata**
 - system: `"i686-linux"`
 - host os: `Linux 4.14.108, NixOS, 18.09.2394.2d656a97297 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2574.a7e559a5504"`
 - channels(black): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Btw side question when I try to upgrade to 19.03 I get the message no tarball found for architecture i686-linux?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70360
