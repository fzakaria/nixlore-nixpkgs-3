From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-optimise.timer empty
Date: Sun, 16 Oct 2016 23:18:20 +0000
Message-ID: <19610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19610
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upon boot (messages taken from `dmesg`), I always see an error about `nix-optimise.timer`.

```
[    2.166140] systemd[1]: nix-optimise.timer: Timer unit lacks value setting. Refusing.
```

Checking the systemd timer makes clear why the error is being emitted:

```
systemctl cat nix-optimise.timer
# /nix/store/3zv276cxsrw0jfmsfbn89nj2j1zc0jdw-unit-nix-optimise.timer/nix-optimise.timer
[Unit]

[Timer]

```

I am fairly certain that nothing is being optimised here :)
### Steps to reproduce
- Set `nix.extraOptions` to `auto-optimise-store = true` in `configuration.nix`
- `nixos-rebuild boot`
- Reboot
## Technical details
- System: 17.03pre93766.14139d1 (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre93766.14139d1"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19610
