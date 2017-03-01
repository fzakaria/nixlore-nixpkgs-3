From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Wed, 01 Mar 2017 01:19:44 +0000
Message-ID: <22945.c283214801@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-283214801
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I tried to do a test with adding "-bindir $dev/bin" (and "-hostbindir $dev/bin") to configureFlags. (I didn't want to sed the .pc file after the fact.) But I'm stopped by:

You can't do this anyway, I tried. Qt hardcodes the path you give for `-bindir` into all the libraries, so you get circular references. I too would like to avoid `moveToOutput`, but it is the only way to break the circular references. Well, aside from rewriting most of qmake.

(qmake is an unqualified disaster. Literally the worst build tool ever. Folks complain about autotools and cmake, but they don't have hardcoded search and install paths. More than once I have been tempted to remove qmake from our Qt build and tell everybody with a qmake-based project to take a hike. I've never done it, though, because I'm a coward.)

One thing I have done in other packages is to replace the pkg-config file before the build. There is probably a `.pc.in` file around somewhere; for a few packages I have simply rewritten the entire thing and copied it into place in `postPatch`. This is bad, but it's not too bad: Gentoo and Debian rarely use the upstream-provided pkg-config file, IIRC.
