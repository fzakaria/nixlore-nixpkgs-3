From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: network-manager segfaults after nixos-rebuild switch
Date: Sun, 02 Apr 2017 14:26:52 +0000
Message-ID: <24564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24564
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After nixos-rebuild switch, the network-manager service goes down and immediately segfaults every time it tries to come up again.

### Steps to reproduce

1. `nixos-rebuild switch`
2. `sudo systemctl start network-manager.service`
3. check journalctl for the segfault message or something, anyway, at this point I don't have working network anymore.

## Technical details

nixos 17.09pre104870.cc779bc421

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24564
