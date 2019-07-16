From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Tue, 16 Jul 2019 16:32:58 +0000
Message-ID: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On a semi-clean install (where no stateVersion is set since upgrade is immediate and no state is expected/important), systemd-timesyncd fails due to https://github.com/NixOS/nixpkgs/pull/61321

Other reports: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-506936820, https://github.com/NixOS/nixpkgs/issues/63688

### Steps to reproduce
1. install nixos 19.03
2. immediately nixos-rebuild switch to nixos-unstable
3. reboot

## Discussion

https://github.com/NixOS/nixpkgs/pull/61321 includes a fix that is only run on stateVersion < 19.09, but most installs with no user-generated state do not have `stateVersion` set, so another solution might be needed.

cc:@andir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64922
