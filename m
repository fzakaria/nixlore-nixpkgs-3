From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve Okular without KDE
Date: Thu, 30 Mar 2017 13:56:02 +0000
Message-ID: <24472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24472
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Okular currently mostly works when started from Nix store. However to save files it requires several KDE daemons started: `kinit` and `plasma-workspace` installed to the system environment solve the problem. I haven't tested if user environment is sufficient. Maybe we want to propagate those packages to environment from Okular? Or even propagate them for all KDE applications?

### Steps to reproduce

1. Run `nix-shell -p okular --run okular`;
2. Try to save file; observe an error;
3. Add `kinit`, `plasma-workspace` to `environment.systemPackages` and rebuild the system;
4. Run `okular` and observe that saving works now.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 186cc512a68e228d8768f4c817f072b112b922d3

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24472
