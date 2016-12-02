From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11: Different deviceSection for different GPU devices
Date: Fri, 02 Dec 2016 17:34:12 +0000
Message-ID: <20861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20861
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recently got a secondary graphics card and I set in configuration.nix the following:

```
services.xserver.deviceSection = ''
   BusID       "PCI:1:0:0"
 '';
```

This configuration propagates to all my GPU devices, which is an issue. Any thoughts on how to tackle with this?

## Technical details

* System: NixOS 17.03.git.5f25ae3
* Nix version: 1.11.4
* Nixpkgs version: 16.09pre90254.6b20d5b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20861
