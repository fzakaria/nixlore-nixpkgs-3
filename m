From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages mismatch
Date: Mon, 05 Mar 2018 01:38:02 +0000
Message-ID: <36318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36318
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just `nixos-rebuild boot --upgrade` and noticed that I received the following package:

```
...
/nix/store/9jfpj80g2il77zs4w7nd2zn6jksvrxda-x86_energy_perf_policy-4.14.24
...
```

My kernel is `4.15.7`, so the versions do not match (which they should).

In my `configuration.nix` I have the following (which will pull the above `4.15.7` kernel version in):

```
boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_copperhead_hardened;
```

Do I have to add another config parameter somewhere?
I would have expected `boot.kernelPackages` to take care of this.

I can, of course, do the following and everything will be okay. But that seems like an ugly workaround:

```
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    linuxPackages = pkgs.linuxPackages_copperhead_hardened;
  };
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7-hardened, NixOS, 18.03pre130719.a66ce38acea (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36318
