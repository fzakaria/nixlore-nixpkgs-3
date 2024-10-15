From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Tue, 15 Oct 2024 05:32:49 +0000
Message-ID: <39976.c2412934513@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-2412934513
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all of the Haskell packages we have which appear to have a direct dependency on gconf (either the Hackage package or the `gnome2` package):

- [ ] gconf
- [ ] gnome-desktop
- [ ] gtkrsync
- [ ] hawitter
- [ ] manatee-core

Generated with `grep "\bgconf\b" -B 6 -A 0 pkgs/development/haskell-modules/hackage-packages.nix | grep ".* = callPackage" | sed 's/"\(.*\)" = callPackage/- [ ] \1/g'`.

I'm not familiar with the Haskell infrastructure in Nixpkgs. Do we drop these? Most appear to be abandoned, with the most recent upload on 2016-05-22 (gconf) and the rest from around 2009 to 2011.
