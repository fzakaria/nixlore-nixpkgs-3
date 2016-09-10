From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Sat, 10 Sep 2016 16:25:54 +0000
Message-ID: <17372.c246120991@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-246120991
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, looks like I need to rebuild from scratch just as @kirelagin had to do. On a fresh 10.12 install, I was able to use most of my pre-built binaries from my private binary cache, but I had problems with several Haskell packages which failed at link time on libiconv. On an in-place 10.12 upgrade, however, I got the `Illegal Instruction: 4` error when trying to run `nix-env`. Strange.

Anyway, downloading the nix tarballs and starting from scratch appears to be working so far. I'll report any issues that come up during the rebuild.
