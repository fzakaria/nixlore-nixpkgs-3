From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` switches out of graphical mode
Date: Sat, 06 Aug 2016 13:25:34 +0000
Message-ID: <17560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17560
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just after running `nixos-rebuild switch` on recent nixos-unstable versions, the desktop environment becomes inaccessible, with an empty dark grey area resembling that seen on boot and shutdown taking focus. Any key strokes sent to it are printed out (with backspace printing previous characters, prefixed with `\`, in reverse), and ctrl-alt-delete causes a reboot. Everything is fine after rebooting, and the switch has taken effect.

This has happened for the last two times I have run `nixos-rebuild switch`. The first time was Wednesday (2016-08-03), I think.

I will do some more testing when this issue has been posted, since testing this usually causes a reboot of the machine I'm writing on.

[configuration.nix](http://nixpaste.lbr.uno/WOBmK-xs)
### Steps to reproduce

`sudo nixos-rebuild switch` and wait.
## Technical details
- System: `16.09.git.d0dbf56 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09.git.d0dbf56"` (nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17560
