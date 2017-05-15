From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: upowerd: critical action configuration
Date: Mon, 15 May 2017 21:21:03 +0000
Message-ID: <25815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25815
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Thinkpad T460p (and, it seems, a lot of the Lenovo Thinkpad line) have a problem resuming from suspend. It may only be an issue if the battery expires before a full suspend complete. Regardless, the workaround is to disable hibernation, especially in low-power situations.

It'd be great if the upowerd module had a "criticalAction" attribute, and maybe "batteryLevels" to control the UPower.conf file

### Steps to reproduce

In my case: leave laptop in office where power is turned off at night. Come back to laptop that must be opened and have the motherboard battery unplugged.

Current workaround: `upowerd.enable = false`

## Technical details

* System: 17.03.1033.99dfb6dce3 (Gorilla) 
* Nix version: nix-env (Nix) 1.11.8 
* Nixpkgs version: "17.03.1033.99dfb6dce3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25815
