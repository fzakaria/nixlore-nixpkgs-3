From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add "dm-snapshot" to kernelModules?
Date: Tue, 09 Jan 2018 12:15:02 +0000
Message-ID: <33646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33646
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After creating an LVM snapshot, system doesn't boot.

### Steps to reproduce

I took an LVM snapshot when running my system:
```
modprobe dm-snapshot
lvcreate -l100%FREE -s -n lv-nixos-snapshot /dev/vg-nixos/lv-nixos
```
Rebooted my system at some point later and got stuck in the boot with error something like: `snapshot target support missing from kernel`. I suppose it's because `modprobe dm-snapshot` isn't run. How can I make my system load that automatically?

This is probably related: https://bugzilla.redhat.com/show_bug.cgi?id=1287940

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33646
