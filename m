From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conky: 1.11.0 - Fails to build with nvidiaSupport
Date: Mon, 24 Dec 2018 22:52:11 +0000
Message-ID: <52797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52797
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I use the following overlay for conky:

```
self: super:

{
  conky = super.conky.override {
    nvidiaSupport = true;
    pulseSupport = true;
  };
}
```

This build fails in `19.03.git.485bf85 (Koi)`. Commenting the `nvidiaSupport` solves the problem. 

## Technical details

Output of `nix-shell -p nix-info --run "nix-info -m"`

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.12, NixOS, 19.03.git.485bf85 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52797
