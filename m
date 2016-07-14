From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: journalctl refuses to read user logs
Date: Thu, 14 Jul 2016 13:06:30 +0000
Message-ID: <16954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16954
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Separate from the nixos approach, systemd has user-configurable units, which can be set up in ~/.config/systemd/user.

These work. However, reading their logs does not; `journalctl --user-unit foo` fails with an ACL error:

```
Failed to search journal ACL: Operation not supported
No journal files were opened due to insufficient permissions.
```
### Steps to reproduce

Run `journalctl --user-unit foo`, as an arbitrary unprivileged user. You do not need to create the unit first.
## Technical details
- System: 16.03.1073.73e28bc (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.1073.73e28bc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16954
