From: "ertw" <ertw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Fri, 13 Mar 2020 02:49:25 +0000
Message-ID: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462
X-GitHub-Login: ertw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I would like to have my Rasberry Pi connect to wifi without requiring user interaction. I have attempted to configure it using both `wpa_supplicant` and `iwd`, and both services are in a failed state on initial login.  I have tried wpa_supplicant both with & without `connman`, and with & without declaratively specifying the connection details of the SSID.

Restarting the service (`systemctl restart wpa_supplicant.service` or `systemctl restart iwd.service`) causes the wireless to immediately connect, and `systemctl status` shows the service in a healthy state.

When I run `journalctl -u iwd`, I see the following error listed:
`NEW_INTERFACE failed: Device or resource busy`

**To Reproduce**
Steps to reproduce the behavior:
1. Install NixOs 19.09 with kernel 4.19 following the wiki guide
2. Attempt to configure wifi using `network.wireless.enable = true;` or `network.wireless.iwd.enable = true;`

**Expected behavior**
The pi should connect to wifi, and the wireless service (iwd or wpa_supplicant) should not crash.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2201.7d31bbceaa1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-unstable-20.09pre215947.82b54d49066, nixos-19.09.2201.7d31bbceaa1"`
 - channels(ertw): `"nixpkgs-unstable-20.09pre215991.93ba4ecd586"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82462
