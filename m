From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM's su, sudo and sudo
Date: Sat, 28 May 2016 13:21:00 +0000
Message-ID: <15758.c222308290@nixpkgs.nixlore.dev>
In-Reply-To: <15758@nixpkgs.nixlore.dev>
References: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758#issuecomment-222308290
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, technically now we know it's possible to avoid all the compile and runtime dependencies on sudo or gksu in the package by leaving it out to the user. This is could be done by not setting the _--with-preferable-sudo_ AND either:
**1.** Delete the config with something like _postInstall = "rm -rf $out/etc";_ which will allow the users to set their own with _environment.etc."spacefm/spacefm.conf"_.
**2.** Use _--sysconfdir = $out/etc_ in the package, and allow the users to declare their own _terminal-su_ and _graphical-su_ without invoking sudo or gksu default dependencies explicitly in the .nix package by creating a package string variable that represents _spacefm.conf_ content similarly to how service packages do things.

IMHO, although _--sysconfdir =$out/etc_ does open the way to a proper - albeit, troublesome - resolution, the former option (to just delete the provided _spacefm.conf_ file) is the easiest and most maintainable option.

Edit: Btw, following https://github.com/NixOS/nixpkgs/issues/183, isn't _--with-bash-path=${stdenv.shell}_ better?
