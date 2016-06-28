From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gedit segfaults with gtk+-3.20.5 on nixos-unstable
Date: Tue, 28 Jun 2016 15:34:08 +0000
Message-ID: <16576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16576
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has already [fixed](http://ftp.gnome.org/pub/gnome/sources/gtk+/3.20/gtk+-3.20.6.news) this and I can confirm that the issue goes away when compiling against gtk+-3.20.6.

What is the process for changes involving mass rebuilds? Should I raise a PR with the gtk version/hash under nixpkgs-master?
### Steps to reproduce
- launch gedit
- press the save button
- type in a filename and press save in the dialog
- notice that gedit crashed
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre85639.453086a (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85639.453086a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16576
