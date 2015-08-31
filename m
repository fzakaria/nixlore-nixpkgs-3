From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: manage lid by default?
Date: Mon, 31 Aug 2015 09:03:47 +0000
Message-ID: <9571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9571
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `services.xserver.displayManager.desktopManagerHandlesLidAndPower` is set to true by default.
This creates a problem for users without desktop environments activated, since lid management simply doesn’t work (and they have to be lucky to find this option).

I propose renaming this option to `displayManager.handleLidAndPower` and set it to `true` by default. Devs creating a new desktop environment can set it `false` in their config, so that it still automatically works when `e.g.` GNOME is activated. It then Just Works in all cases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9571
