From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pantheon: enabling Pantheon takes over defaultSession
Date: Tue, 05 May 2020 08:47:31 +0000
Message-ID: <86907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86907
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pantheon basically forces `defaultSession` to _pantheon_. User must use `lib.mkForce` to override which is an antipattern.

**To Reproduce**
Steps to reproduce the behavior:
```
services.xserver.desktopManager.pantheon.enable = true;
services.xserver.displayManager.defaultSession = "<not_pantheon>";
```
```
error: The option `services.xserver.displayManager.defaultSession' has conflicting definitions, in `/etc/nixos/xserver.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/pantheon.nix'.
```
**Expected behavior**
`<not_pantheon>` is set as default session

**Notify maintainers**
@worldofpeace

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
module: pantheon.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86907
