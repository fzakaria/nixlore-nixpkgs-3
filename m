From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 14:26:27 +0000
Message-ID: <1718.c34575164@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34575164
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess one of the following is going on here:
- `gnome-terminal-3.4.1.1` should depend on gtk+ version 2, but Nix is giving it version 3
- `gnome-terminal-3.4.1.1` should depend on gtk+ version 3, but for some reason the version of this package in Nix is missing the `gtk-builder-convert` script
