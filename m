From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Fri, 29 Jul 2016 09:32:50 +0000
Message-ID: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, TexLive is the last package to depend on lesstif.  Lesstif was abandoned circa 2012 (http://lesstif.sourceforge.net/ dates the last commit to May 27, 2009) when motif became available under lgpl. By contrast, motif just received an update and is available in nixpkgs (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/motif/default.nix).

As such, if a Mac user could port the motif package to darwin, it would be possible to completely deprecate lesstif.
### How to fix:
1. ~~Try to compile motif on darwin with the demos. Resolve any issues.~~ (DONE; https://github.com/NixOS/nixpkgs/issues/17410)
2. ~~Disable demos.~~ (DONE; https://github.com/NixOS/nixpkgs/issues/17410)
3. ~~Try porting catclock (it should work as is since it's very minimal x11 and motif and upstream already tested it on mac).~~ (DONE; https://github.com/NixOS/nixpkgs/issues/17410)
4. Try switching TexLive to motif. (TODO;)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17359
