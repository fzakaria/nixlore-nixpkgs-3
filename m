From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch --rollback scrambled ownership of home directories
Date: Sat, 18 Mar 2017 13:50:25 +0000
Message-ID: <24010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24010
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I did all of this on a production server in frantic recovery so I didn't spend time messing around with the cause.

I ran `nixos-rebuild switch` on a NixOps-managed server and learned that is a horrible idea. I use `users.mutableUsers = false` and apparently the switch decided to shut everything down and remove all my users. I quickly ran `nixos-rebuild switch --rollback` which thankfully (!) put everything back. However it appears that it put something back incorrectly: permissions on the users' `/home` directory. Here's basically what happened. I had 4 users, let's just call them A, B, C, and D. Each user had a home directory named after his name: `/home/A`, `/home/B`, `/home/C`, `/home/D`. Naturally each home directory should be *owned* by the respective user. However, after the rollback, I found that the ownership of each home folder belonged to a *different* user! For example, `/home/A` was owned by user C, `/home/B` was owned by user A, etc. It seemed random but I don't know if it actually is (it could be some off-by-one error somehow).

The same thing happened to the folders in `/nix/var/nix/profiles/per-user` and `/nix/var/nix/gcroots/per-user`.

In every case, users like `root` and `nginx` were not affected, only the users I had added in `users.users` in my deployment.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

Using: https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-17.03pre101896.4a524cf/nixexprs.tar.xz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24010
