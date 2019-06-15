From: "praetorg" <praetorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parallel building of sqlite does not necessarily build
Date: Sat, 15 Jun 2019 13:08:05 +0000
Message-ID: <63157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63157
X-GitHub-Login: praetorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

commit 93982349c8ed4ddc88e62cb970ac6fdd331ee766 unbuildable on my machine. sqlite3.h cannot be found (race?). Zen architecture, 6c 12t. I reverted to previous commit and it built without issue.

### Steps to reproduce

Build sqlite on zen architecture. I can't test whether zen+ or further works.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0, NixOS, 19.09.git.318355d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre180355.64248ab967d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63157
