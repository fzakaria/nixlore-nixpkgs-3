From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea-community 2018.1 and primusrun (NVIDIA Optimus): Java segfault
Date: Mon, 23 Apr 2018 11:26:04 +0000
Message-ID: <39361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39361
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @edwtjo (idea-community package maintainer)

## Issue description

After upgrading to NixOS 18.03 and idea-community **2018.1**, running the latter with `primusrun` (i.e. NVIDIA optimus) produces a segfault.

* `optirun` does not segfaults, but hangs indefinitely
* running `idea-community` on its own works

Note that the segfault does **not** happen with the previous version of idea-community, i.e. **2017.3**

### Steps to reproduce

1. Install NixOS 18.03 with bumblebee (NVIDIA Optimus)
2. Install `idea-community` from the unstable channel in your user profile
3. run `primusrun idea-community`


#### Outputs

Segfault Log file: https://gist.github.com/stefano-m/03caaba4e37b2a966714ed272b7a3258

## Technical details

```shell
 nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132083.06c576b0525"`
 - channels(user): `"unstable-18.09pre137816.255a833e841"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

Note that I am using the *hardened* kernel and have built primusrun with **no** 32bit support (as the kernel does not run 32bit executables in a 64bit environment).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39361
