From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do we use kdeApp wrapper for applications not part of the official KDE Applications?
Date: Wed, 03 Aug 2016 02:45:55 +0000
Message-ID: <17467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17467
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@ttuegel has done some great work on making it super easy to build applications against the KDE framework, so in order to build http://www.aelog.org/kronometer, all I had to do was:
1. add a reference in `pkgs/desktops/kde-5/applications.nix`
2. add the actual derivation (I just copied the one for `kcalc` and adjusted it slightly)
3. manually add the source reference in `srcs.nix`.

All in all - 5 minutes worth of work and kronometer was running. Very smooth.

Now, the problem is that `kronometer` isn't distributed as part of the KDE Applications bundle, so the script that generates the `srcs.nix` file will overwrite my manual changes made in step 3 on the next run and embedding the `src` attribute inside the main definition doesn't work as `kdeApp` expects the `srcs.kronometer` attribute to exist.

So what is the proper way to use kdeApp to build applications when said application is not part of the official KDE Applications distribution? Or should we modify `kde-app.nix` to allow embedding `src` as part of the derivation instead of inside `srcs.nix`?
## Technical details
- NixOS: 16.09.git.5c75180 (Flounder)
- Nix: nix-env (Nix) 1.11.2
- nixpkgs: 16.09pre87801.26a2392

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17467
