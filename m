From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Safe" auto-upgrades
Date: Mon, 12 Feb 2018 18:56:06 +0000
Message-ID: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have an [auto-upgrade mechanism](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/auto-upgrade.nix) which runs `nixos-rebuild switch --upgrade` on a systemd timer.

I think it'd be a massive selling point for NixOS if we could do *safe* auto-upgrades. Namely, give users an option to add in safety checks (e.g., is the httpd returning the correct response to this test request, etc.), which NixOS tries to run after an upgrade, and if any of them fail, it rolls back.

IMO, the lack of this functionality is why auto-upgrading is not a default for Linux boxes in the real world, and NixOS's ability to do clean rollbacks is what can make it possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34902
