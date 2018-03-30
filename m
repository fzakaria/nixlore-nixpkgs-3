From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git fails on /nix/var/nix/db is not writeable
Date: Fri, 30 Mar 2018 21:04:00 +0000
Message-ID: <38150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38150
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

milan@nixos> nix-prefetch-git https://github.com/PolicyStat/htmltreediff "fa1ca1450dc7c129f83c5ec85bfd1aa528db8b00"                                                     ~
Initialized empty Git repository in /tmp/git-checkout-tmp-xdq3newW/htmltreediff-fa1ca14/.git/
remote: Counting objects: 35, done.
remote: Compressing objects: 100% (30/30), done.
remote: Total 35 (delta 1), reused 18 (delta 1), pack-reused 0
Unpacking objects: 100% (35/35), done.
From https://github.com/PolicyStat/htmltreediff
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.8, NixOS, 18.09.git.5fabc51 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(milan): `"nixos-17.03pre96925.1c50bdd"`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38150
