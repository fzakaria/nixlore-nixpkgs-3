From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkd cannot set hostname from DHCP
Date: Sat, 25 May 2019 01:31:58 +0000
Message-ID: <62034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62034
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to migrate a machine from using NetworkManager and dhcpcd to networkd and iwd. However, this seems to break my hostname being assigned by DHCP on boot.

### Steps to reproduce
Set `network.hostName = ""`, `networking.useNetworkd = true`, and `systemd.network.enable = true`. Upon rebuild and reboot, hostname will be "localhost" and the output of `systemctl status systemd-networkd` ends with `Could not set hostname: Changing system settings via systemd is not supported on NixOS.`

## Technical details
- system: `"x86_64-linux"`
- host os: `Linux 4.19.45, NixOS, 19.03.172731.3efdf45dbd1 (Koi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.2.2`
- channels(root): `"nixos-19.03.172731.3efdf45dbd1" `
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62034
