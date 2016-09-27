From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Tue, 27 Sep 2016 22:41:25 +0000
Message-ID: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I looked around I found this:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1070207/comments/21

`modprobe -rv psmouse && modprobe -v psmouse`, as noted in the comment above, makes it work again.

I do have the following set:
`hardware.trackpoint.enable = true;`
### Steps to reproduce

To me it seems like it stops working sporadically. I have not yet been able to identify what could cause this problem.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09beta430.c4469ed (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09beta430.c4469ed"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19022
