From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Better dconf support, and removal from packages
Date: Tue, 24 Nov 2015 09:24:05 +0000
Message-ID: <11239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11239
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we have some bad experience with dconf:
- Packages hardcode the gio module. This is good because it keeps abi compatibility with the linked glib, however it's also true that gio modules API hasn't seen any change since its first release in version 2.30.
- NixOS modules add `dconf` to the system packages, making it impractical for the user to disable it.

Proposal:
- Remove dconf references from every package.
- Add `services.dconf.enable`, which adds the system package and the `GIO_MODULE` env var.

This way we cleanup packages, make it possible for services to `services.dconf.enable = mkDefault true;` and let the user disable it with `services.dconf.enable = false;`.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11239
