From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCAD 5 missing modules
Date: Thu, 25 Oct 2018 04:43:11 +0000
Message-ID: <49089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49089
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

KISYSMOD and KISYS3DMOD point to missing directories. On my system they are `/nix/store/dlx19m6rpfh79nqng9n7yxflr1vkqyn0-kicad-5.0.0/share/kicad/modules` and `/nix/store/dlx19m6rpfh79nqng9n7yxflr1vkqyn0-kicad-5.0.0/share/kicad/modules/packages3d/`, respectively. Neither of these paths exist though. I do see a few other kicad-5.0.0 directories in the Nix store, but I'm not sure if I should use those (and if so, which one).

### Steps to reproduce

1. `rm -rf ~/.config/kicad`
2. `kicad`
3. View the environment variables (Preferences > Configure Paths...)

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - channels(alex): `"nixpkgs-18.09pre151052.4477cf04b67"`
 - nixpkgs: `/home/alex/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49089
