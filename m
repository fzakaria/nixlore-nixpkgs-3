From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement permittedUnfreePackages
Date: Wed, 13 Feb 2019 03:18:22 +0000
Message-ID: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

**allowUnfreePredicate** is too complicated for the most common usecase: allow individual unfree packages.

```
  nixpkgs.config = {
    allowUnfreePredicate = (pkg: builtins.elem (builtins.parseDrvName pkg.name).name [ "flashplayer" "vscode" ]);
    firefox = {
      # constantly broken https://github.com/NixOS/nixpkgs/issues/55657
      #enableAdobeFlash = true;
    };
  };
```

I suggest to add **permittedUnfreePackages** (name similar to permittedInsecurePackages) as discussed in https://github.com/NixOS/nixpkgs/issues/49774:

```
  nixpkgs.config = {
    permittedUnfreePackages = [ "flashplayer" "vscode" ];
  };
```

Document it as the suggested way for this usecase and add a proper example for allowUnfreePredicate where it's needed.

### Steps to reproduce

See `configuration.nix` as a former Ansible user and think it's way too complicated.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2137.168cbb39691 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.09.2137.168cbb39691, nixos-hardware, nixos-unstable-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55674
