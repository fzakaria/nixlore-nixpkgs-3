From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Fri, 05 Jun 2020 13:09:55 +0000
Message-ID: <73725.c639470111@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-639470111
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved at least some of the problems this caused. I essentially did what Podfinkx suggested, but the Nix store `fonts.conf` for some reason made all fonts look the same. I copied this snippet from `/etc/fonts/fonts.conf` to the Nix store `fonts.conf`:
```
<dir>/usr/share/fonts</dir>
	<dir>/usr/X11R6/lib/X11/fonts</dir> <dir>/opt/kde3/share/fonts</dir> <dir>/usr/local/share/fonts</dir>
	<dir prefix="xdg">fonts</dir>
	<!-- the following element will be removed in the future -->
	<dir>~/.fonts</dir>
```
...and it started to work.
