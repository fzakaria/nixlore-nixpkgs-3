From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS Catalina multi-user install doesn't load the Nix daemon correctly
Date: Wed, 01 Jan 2020 10:05:31 +0000
Message-ID: <76777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76777
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Rebooting after a multi-user install doesn't reload the Nix daemon, making most Nix commands fail.

**To Reproduce**
Steps to reproduce the behavior:
1. Install Nix multiuser on macOS:
   ```bash
   sh <(curl https://nixos.org/nix/install) --daemon
   ```
2. Reboot
3. Run any Nix command that needs the Nix daemon to be running

**Expected behavior**
Not failing

**Screenshots**
Not a screenshot, but:
```
$ nix-shell -p nix-info
error: cannot connect to daemon at '/nix/var/nix/daemon/socket': Connection refused
(use '--show-trace' to show detailed location information)
```
**Additional context**
- macOS Catalina
- One can temporarily fix the problem by running
  ```bash
  sudo launchctl laod org.nixos.nix-daemon.plist
  ```
- It does work immediately after install, before rebooting

**Metadata**
- system: `"x86_64-darwin"`
- host os: `Darwin 19.2.0, macOS 10.15.2`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.1`
- channels(root): `"nixpkgs-20.03pre206786.62ef779f2a5"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76777
