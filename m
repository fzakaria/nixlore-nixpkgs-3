From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg logs are lost with SDDM
Date: Sat, 27 Aug 2016 12:56:57 +0000
Message-ID: <18034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18034
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using SDDM (`services.xserver.displayManager.sddm.enable=true`) with the latest nixpkgs apparently results in X server logs going to nowhere. They do not show up in the journal of `display-manager.service` (`journalctl -u display-manager.service`). Only specific messages from SDDM show up there.

This is a regression caused by https://github.com/NixOS/nixpkgs/commit/d84741a4bfb6ed2531ec7154479c147d2c9a737c.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18034
