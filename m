From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: big \ many fonts stall the display manager (lightdm) and prevent login
Date: Sat, 27 Aug 2016 13:58:40 +0000
Message-ID: <18035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18035
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

big \ many fonts (nerdfont, for instance) cause lightdm to halt \ delay for a prolonged time leaving the user watching a black screen while the font cache is being rebuild.

A workaround is to set `nix.useSandbox = true;`, and add/remove a font to force a rebuild. Following a reboot, the system should boot properly.

(the issue seemed to have surfaced\resurfaced post audit 2.4.4 -> 2.6.6 but there's no clear consensus on this. oddly, setting audit=0 fails to help while reverting to the older audit did help...)
### Steps to reproduce

minimal configuration.nix for build-vm: https://gist.github.com/RamKromberg/a12c04bd24ba91e1faf4f7b1dd7b5faf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18035
