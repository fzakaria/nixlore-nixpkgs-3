From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos manual: local version references online links (github)
Date: Sat, 12 Sep 2015 11:28:56 +0000
Message-ID: <9820.c139750234@nixpkgs.nixlore.dev>
In-Reply-To: <9820@nixpkgs.nixlore.dev>
References: <9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9820#issuecomment-139750234
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a sidenote: I use this script to open the current manual:
``` shell
#!/bin/sh
# build the current nixos manual and open the given file.
# nixos <file> <path-to-nixpkgs>
# where <file> is e.g. index or options

WHAT=$1
NIXPKGS=$2

cd "$NIXPKGS"
STOREPATH=$(nix-build nixos/release.nix -A manual.x86_64-linux | tail -n 1)

xdg-open "$STOREPATH/share/doc/nixos/$WHAT.html"
```
