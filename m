From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: High CPU utilization in Blueman 2.1.1 and no tray-icon
Date: Sun, 20 Oct 2019 03:34:48 +0000
Message-ID: <71421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71421
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since upgrading to NixOS 19.09, I started to notice a higher CPU utilization than normal in my notebooks running it (this was clear by the fast battery consumption and my fans running more frequently than normal). Also, Bluetooth tray-icon disappeared (I use i3wm as my desktop manager).

Today I took sometime to investigate this issue and traced it to Blueman 2.1.1. I decided to downgrade Blueman 2.0.8 and my tray-icon came back and CPU usage is down.

**To Reproduce**
This bug probably needs Bluetooth hardware to reproduce.
Steps to reproduce the behavior:
1. Add `hardware.bluetooth.enable = true` and `environment.systemPackages = [ pkgs.blueman ];` to your `/etc/nixos/configuration.nix` 
2. At least in i3wm, the Bluetooth tray-icon does not appear anymore
3. Look at the CPU utilization of Blueman process (using something like `ps aux | grep '[b]lueman'`). You will see spikes of more than 20% CPU utilization, that is clearly abnormal

**Expected behavior**
The Bluetooth icon should appear and CPU utilization should be low.

**Additional context**
Using the old Blueman recipe from NixOS 19.03 makes everything work as it should again: https://github.com/NixOS/nixpkgs/blob/nixos-19.03/pkgs/tools/bluetooth/blueman/default.nix

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b"`
 - channels(thiagoko): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71421
