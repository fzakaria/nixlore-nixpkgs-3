From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Thu, 21 May 2015 08:46:53 +0000
Message-ID: <7810.c104183754@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-104183754
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `git checkout 41b53577a8f2 -- pkgs/development/libraries/ncurses` and both cabal2nix and cabal-install worked.

Prior to that, I also tried naively making libncurses.so.5 a symlink to libncurses.so at the end of the postInstall, but that gave a "file too short" error.
