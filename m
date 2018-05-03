From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 13:53:31 +0000
Message-ID: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Debian SCM moved to gitlab at new URI!
At some point in recent time, Debian maintenance team migrated SCM from http://anonscm.debian.org to https://salsa.debian.org. In the process, redirects have not been provided, the old site is still up, but contains none of the expected content at 404.

Whoever moderates issues here, please rename this one appropriately and assign severity and somehow let package maintainers know about this, it looks like this move by Debian is going to affect quite a few things.

### Steps to reproduce
Try building any package that depends on anything from the old debian SCM, in my case it was qt48 (nixpkgs/pkgs/development/libraries/qt-4.x/4.8/default.nix)

A patch is being pulled from http://anonscm.debian.org/cgit/pkg-kde/qt/qt4-x11.git/plain/debian/patches/kubuntu_39_fix_medium_font.diff?id=21b342d71c19e6d68b649947f913410fe6129ea4 and fails, since the new version is available at https://salsa.debian.org/qt-kde-team/qt/qt4-x11/raw/21b342d71c19e6d68b649947f913410fe6129ea4/debian/patches/kubuntu_39_fix_medium_font.diff

Relevant part of qt48 default.nix: https://github.com/NixOS/nixpkgs/blob/ef01f17c2dcfea87669019349d7d11bb32fd4d88/pkgs/development/libraries/qt-4.x/4.8/default.nix#L80-L85

Thanks for taking a look!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39927
