From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot: default boot entry ignored with systemd v245
Date: Thu, 30 Apr 2020 21:47:56 +0000
Message-ID: <86422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86422
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
With systemd-boot  v245, the `default` set in `loader.conf` by `systemd-boot-builder.py` is no longer respected. In the current state, it will always choose the boot loader entry with the largest `version` in the loader `.conf` file. This corresponds to the largest generation number.

**To Reproduce**
Steps to reproduce the behavior:
1. On `nixos-unstable`, run `bootctl install` or `bootctl update` to ensure the latest `systemd-boot` is used. 
2. Run `nixos-rebuild boot --rollback` to switch back to a previous generation.
3. Reboot and notice that it still defaults to the latest generation, not the previous one.

**Additional context**
This is a result of the following change:  https://github.com/systemd/systemd/commit/6cd12ebcfe459466257ea63022a32515d756e719
The fix seems fairly straightforward, to just have `systemd-boot-builder.py` include the `.conf` suffix on the `default` entry in the `loader.conf` file. However, we would still have a problem if the user is using an older version of `systemd-boot` (if he or she hasn't updated with `bootctl update`).
Similarly, a user who hasn't updated `systemd-boot` using `bootctl update` since updating to `v235` would not encounter this issue, since the `default` is still correct for their version of `systemd-boot`.

Upstream issue: https://github.com/systemd/systemd/issues/15068

**Notify maintainers**
@flokli  @andir @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86422
