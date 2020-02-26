From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading keybase-gui can break
Date: Wed, 26 Feb 2020 16:57:59 +0000
Message-ID: <81130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81130
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upgrading `keybase-gui` can break the app until we restart the associated `keybase` service.

**To Reproduce**
Steps to reproduce the behavior:
1. Wait for an update to be available for `keybase-gui` and switch to that update
2. You may notice that the keybase-gui app is broken. See https://github.com/keybase/client/issues/22755
3. Running `keybase-gui` on the console would print messages like `Service is running v5.0.0, while client is running v5.1.1` 

**Expected behavior**
Upgrading `keybase-gui` should work without manual user intervention to fix the stale state.

**Screenshots**
See https://github.com/keybase/client/issues/22755 for a screenshot.

**Additional context**
Per keybase maintainers, it looks like upgrading a keybase-gui should involve automatically restarting the keybase service, which our Nix derivation does not seem to do. I can confirm that manually restarting it via `systemctl --user restart keybase.service` fixes the problem. But it would not be ideal having to do on every update to keybase-gui.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.2, NixOS, 20.09pre214664.d363be93b49 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214664.d363be93b49, home-manager, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81130
