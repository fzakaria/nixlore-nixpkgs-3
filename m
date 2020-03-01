From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MATE: no screen lock after suspend
Date: Sun, 01 Mar 2020 13:48:52 +0000
Message-ID: <81434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81434
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using the MATE desktop, the screen lock is not activated after suspending to RAM.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.xserver.desktopManager.mate.enable = true;`
2. Suspend the screen with `systemctl suspend`.
3. Wake the screen up again.

**Expected behavior**
The screen lock should activate, asking the user to input their password.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.106, NixOS, 19.09.2166.ce9f1aaa39e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2166.ce9f1aaa39e, u-20.09pre215033.ddc2f887f5f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpkgs.mate
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.mate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81434
