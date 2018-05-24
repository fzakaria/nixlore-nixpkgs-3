From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't disable NixOS service modem-manager
Date: Thu, 24 May 2018 21:11:04 +0000
Message-ID: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Given following module change:
```
{
  networking.network-manager.enable = true;
}
---->
{
  networking.network-manager.enable = true;
  systemd.services.modem-manager.enable = false;  # <-- this line was added
}
```
We get inconsistent behavior on activation:
1. When doing `nixos-rebuild switch`, `modem-manager` service is stopped.
2. But on system start (or reboot), `modem-manager` service is started. On subsequent `nixos-rebuild switch` it is stopped.

### Steps to reproduce
When using Network Manager try to disable Modem Manager service. Even it is stopped, it is then started after reboot

Reported in https://discourse.nixos.org/t/permanently-disable-systemd-services/263/1

## Technical details

NixOS 18.03

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41055
