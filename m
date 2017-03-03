From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build can't build Haskell executables that depend on postgresql-libpq
Date: Fri, 03 Mar 2017 17:23:36 +0000
Message-ID: <23454.c284015607@nixpkgs.nixlore.dev>
In-Reply-To: <23454@nixpkgs.nixlore.dev>
References: <23454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23454#issuecomment-284015607
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thus, I believe we need to add an entry to `cabal2nis`'s per-package fixes to have it use `librarySystemDepends = [ postgresql.lib postgresql ];`.

CC @peti 

Likely related:

* https://github.com/NixOS/nixpkgs/issues/17722
* https://github.com/NixOS/nixpkgs/issues/17575
