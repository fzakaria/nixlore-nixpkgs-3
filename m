From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 04 Aug 2019 11:06:54 +0000
Message-ID: <43795.c517994114@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-517994114
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `static-haskell-nix` uses a pinned version of nixpkgs, and the build server builds only changes made directly to `static-haskell-nix`; it doesn't follow `nixpkgs` `master` or a release branch.

However, I think it would be a good idea to set up CI so that it does additionally follow e.g. nixpkgs `master` and `release-19.03`, so that we know very quickly when upstream nixpkgs break things, and so that we can already "practice" for the time when static-haskell-nix is upstreamed and moves in lockstep with nixpkgs.

(Though as @vaibhavsagar said, a plain `nix-env -iA nixpkgs.pandoc` will always be from the normal `nixpkgs` as specified; it'd have to be at least something like `nix-env -iA nixpkgs.haskellPackagesStatic.pandoc` even after upstreaming.)
