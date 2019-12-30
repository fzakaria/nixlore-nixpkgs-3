From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: "CrossCode" won't start
Date: Mon, 30 Dec 2019 06:24:34 +0000
Message-ID: <76685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mostly detailed [here](https://discourse.nixos.org/t/steam-game-wants-libatspi-so-how-to-fix-this-properly/5208) from discorse. Pasting comments below:

> A game I’d like to play (CrossCode) doesn’t start using Steam out of the box, complaining of a missing libatspi.so.0. I was able to fix that by:
    nix-build -A at-spi2-core '<nixpkgs>' (which, say, installs into $directory-for-libatspi/lib)
    Setting the game’s launch options to LD_LIBRARY_PATH="$directory-for-libatspi/lib:$LD_LIBRARY_PATH" %command%
However, this doesn’t seem like a permanent or smart fix. How do I improve on that? Is it a fix for the Steam package in nixpkgs? I’d imagine it already includes some well-known .so files in its environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76685
