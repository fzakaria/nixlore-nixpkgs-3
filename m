From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs manual references not existing rustStable
Date: Fri, 23 Feb 2018 11:46:07 +0000
Message-ID: <35391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35391
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I couldn't find what is `rustStable` mentioned at https://nixos.org/nixpkgs/manual/#users-guide-to-the-rust-infrastructure it looks like top-level attributes `rustc` and `cargo` exist instead


### Steps to reproduce

Using advice from that manual section fails:
```
[kirill@qnixos:~]$ nix-shell -p rustStable.rustc -p rustStable.cargo
error: undefined variable ‘rustStable’ at (string):1:94
(use ‘--show-trace’ to show detailed location information)
```

## Technical details

```
[kirill@qnixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.12, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(kirill): `""`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3, nixpkgs-18.03pre123927.5be70c39f3e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35391
