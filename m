From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X Windows freezes on launch since upgrading to 17.03
Date: Tue, 12 Sep 2017 22:01:05 +0000
Message-ID: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ever since I upgraded from 16.09 to 17.03, X Windows freezes immediately after login. I've tried disabling gdm and using the NixOS default display manager (I believe SLiM?) as well as disabling gnome and xmonad. The problem persists unless I disable X server entirely, even with just the default display manager and xterm.

### Steps to reproduce

My configuration.nix: https://github.com/Sophia-Gold/configuration.nix/blob/master/configuration.nix)

Journalctl dumps:
- With gdm + gnome3 + xmonad: https://gist.github.com/Sophia-Gold/31d56817b0300cebbc2fbcd6de4e64fa
- With gdm disabled: https://gist.github.com/Sophia-Gold/66d46601d8c99ab0228896dd4be361ac
- With gdm and gnome3 disabled: https://gist.github.com/Sophia-Gold/b9f7246286882b03c8eadcfdaf0e15f9
- Default display manager and xterm: https://gist.github.com/Sophia-Gold/21af626e8744b0186ff6c8866c5477c0
- Successful boot with X server disabled: https://gist.github.com/Sophia-Gold/966e948870605efc7ee881a16191ebed

## Technical details

* System: NixOS 17.03
* Nix version: 1.11.9
* Nixpkgs version: 17.03.1853.b7e4857dd9
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29290
