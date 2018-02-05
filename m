From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install gnumake man-pages to profile
Date: Mon, 05 Feb 2018 04:18:18 +0000
Message-ID: <34608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU Make does not install man pages into the active profile.

### Steps to reproduce
If, for example installing GNU Make via.
`nix-env -iA nixos.gnumake`
`nix-env -iA nixos.gnumake.man`

nix-env reports successful install, I even have the man-pages in my /nix/store
`/nix/store/gx70gyfwdkqf5vlicm9dwaqyklxqzzax-gnumake-4.2.1-man`

but these pages are not in my ~/.nix-profile

configuration.nix is default:
`programs.man.enable = true;`

Have I installed these incorrectly, or require an additional config line?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34608
