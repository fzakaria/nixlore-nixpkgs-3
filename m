From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build emacs on latest nixos unstable
Date: Wed, 24 Jan 2018 15:07:23 +0000
Message-ID: <34230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34230
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to upgrade from ``nixos-18.03pre125953.5402412b972`` to ``nixos-18.03pre126063.95880aaf062``, with ``package = (emacs.override { imagemagick = pkgs.imagemagickBig; } );`` in my config, I get:
```
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-18.03pre126063.95880aaf062/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-18.03pre126063.95880aaf062/nixexprs.tar.xz’... [9113/10273 KiB, 2277.1 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/17pbm61d56a7qpgfm08byvwlkg3fyq29-emacs-25.3.drv
  /nix/store/6phl5w2lgf2f110002f6520a39f0p2zc-emacseditor.drv
  /nix/store/jxmihmwx5nmhqvf0l7jy341vmymc4ay4-guitarix-0.36.1.drv
  /nix/store/sbpm4v3kfk4gp72ck3n8mhdyrdv8ya7i-system-path.drv
  /nix/store/qryc0zr0h451x28qz7d2mybm5ci9y007-dbus-1.drv
  /nix/store/652sr20ni6b2bv9pi70iks9l0jk9n8cq-unit-dbus.service.drv
  /nix/store/6vxh7nbkwnswfkm2inlmwgi11v6py5x5-unit-systemd-fsck-.service.drv
  /nix/store/lm6hkrbk80xmr8pb0sj58whpv9g2mf1b-unit-polkit.service.drv
  /nix/store/99458hfcjpjn4f45cm2xpzs2zl8v3bkr-system-units.drv
  /nix/store/hmqkqgcaczsnif522c3qdir9s9jm54k3-set-environment.drv
  /nix/store/cnb76dqygaaj9snh0mirl974b7xbp8pg-etc-profile.drv
  /nix/store/dh3gmsjvapyf00wl9h5ap7ssqx3a2q4s-etc-zshenv.drv
  /nix/store/6iy9lmg4cmimja99v6pbyrrbqq519bfa-unit-emacs.service.drv
  /nix/store/i69xgpp7001079qdj67gaf3ijw1zwp0c-user-units.drv
  /nix/store/06jq4cksnz7v2qnxnvbp4sna68g0l9s9-etc.drv
  /nix/store/g18d2p3gy4rl53755j74sqp98jdwv1gd-nixos-system-thinknix-18.03pre126063.95880aaf062.drv
building path(s) ‘/nix/store/074wycdl5nkg43y1k36sv9q9fka9lybs-emacs-25.3’
building path(s) ‘/nix/store/j24ccfwdmvk54vm70l061bsmk44b9yp9-guitarix-0.36.1’
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 453: warning: command substitution: ignored null byte in input
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 453: warning: command substitution: ignored null byte in input
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 453: warning: command substitution: ignored null byte in input
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 524: source: /nix/store/h89vvly0zzh48gjq3jnqljp0bq7vgfcd-hook/nix-support/setup-hook: cannot execute binary file
/nix/store/4zaswd1lyncz1jmjkfd3hjz33vakpwx7-stdenv/setup: line 524: source: /nix/store/h89vvly0zzh48gjq3jnqljp0bq7vgfcd-hook/nix-support/setup-hook: cannot execute binary file
builder for ‘/nix/store/17pbm61d56a7qpgfm08byvwlkg3fyq29-emacs-25.3.drv’ failed with exit code 126
cannot build derivation ‘/nix/store/6phl5w2lgf2f110002f6520a39f0p2zc-emacseditor.drv’: 1 dependencies couldn't be built
builder for ‘/nix/store/jxmihmwx5nmhqvf0l7jy341vmymc4ay4-guitarix-0.36.1.drv’ failed with exit code 126
cannot build derivation ‘/nix/store/sbpm4v3kfk4gp72ck3n8mhdyrdv8ya7i-system-path.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/qryc0zr0h451x28qz7d2mybm5ci9y007-dbus-1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hmqkqgcaczsnif522c3qdir9s9jm54k3-set-environment.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/lm6hkrbk80xmr8pb0sj58whpv9g2mf1b-unit-polkit.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6vxh7nbkwnswfkm2inlmwgi11v6py5x5-unit-systemd-fsck-.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/cnb76dqygaaj9snh0mirl974b7xbp8pg-etc-profile.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dh3gmsjvapyf00wl9h5ap7ssqx3a2q4s-etc-zshenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/652sr20ni6b2bv9pi70iks9l0jk9n8cq-unit-dbus.service.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6iy9lmg4cmimja99v6pbyrrbqq519bfa-unit-emacs.service.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/99458hfcjpjn4f45cm2xpzs2zl8v3bkr-system-units.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/i69xgpp7001079qdj67gaf3ijw1zwp0c-user-units.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/06jq4cksnz7v2qnxnvbp4sna68g0l9s9-etc.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/g18d2p3gy4rl53755j74sqp98jdwv1gd-nixos-system-thinknix-18.03pre126063.95880aaf062.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/g18d2p3gy4rl53755j74sqp98jdwv1gd-nixos-system-thinknix-18.03pre126063.95880aaf062.drv’ failed
```

My full config is here: https://github.com/magnetophon/nixosConfig/blob/master/common.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03.git.9a11956 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(bart): `""`
 - channels(root): `"nixos-18.03pre126063.95880aaf062"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34230
