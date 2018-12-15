From: "jeannieyeliu" <jeannieyeliu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Has mismatch for noto-fonts-2017-10-24-phase3-second-cleanup on nixpkgs version 18.09
Date: Sat, 15 Dec 2018 04:03:49 +0000
Message-ID: <52155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52155
X-GitHub-Login: jeannieyeliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix report hash mismatch when installing nixos version 18.09
there needs to be "backport" of the update to noto-fonts to 18.09 branch
```
[root@nixos:~]# nixos-install 
building the configuration in /mnt/etc/nixos/configuration.nix...
warning: dumping very large path (> 256 MiB); this may run out of memory
hash mismatch importing path '/nix/store/kbsbjck1hk2b9ysx7n85km3rj6fx2h4w-noto-fonts-2017-10-24-phase3-second-cleanup'; expected hash 'sha256:013l816cq9svdji266sccscm9sf9pfn472gq9lnqkzlwaxx9qrrl', got 'sha256:010wflxcgjk5agpp4sxyim73r526cf59dn1bn2df12vvydk2vvyi'
cannot build derivation '/nix/store/z20ll60i2pif9k8nib0y0jigapyl0ydm-X11-fonts.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ih8va0g1xrcv5wdi6migq55i52j5v5d-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wq8h0a963byr6qh7m5krc6x8ab4b99c9-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f01hda0pqg5s15hvzzs2ndskr1l1zy5a-fonts.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b8yghzi1rnf4a0n23ymnf3n9jd5gw2wp-xserver.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yqk3lskvhyili4xvwp2qh3g0jk469yfp-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ywjyvjx5033ymjdq2blyvmrsaq5d302b-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fn4ir08qvkqkb3ywzq6gdm63i0c4nla4-nixos-system-matrix-sidekick-18.03.133086.c1ef96ebdbd.drv': 1 dependencies couldn't be built
[0 built (1 failed), 437 copied (1 failed) (1486.8 MiB), 257.3 MiB DL]
error: build of '/nix/store/fn4ir08qvkqkb3ywzq6gdm63i0c4nla4-nixos-system-matrix-sidekick-18.03.133086.c1ef96ebdbd.drv' failed
```



### Steps to reproduce

```
desktopManager = {
          xterm.enable = false;
          plasma5.enable = true;
        };
```
```
fonts = {
      enableFontDir = true;
      enableDefaultFonts = true;
      enableGhostscriptFonts = true;
};

```

nixpkgs commit hash is 4f3446f2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52155
