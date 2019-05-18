From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 18 May 2019 22:54:05 +0000
Message-ID: <43795.c493712831@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-493712831
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** I experimented with 2 big branches of improvements: Using `pkgsStatic` (instead of to `pkgsMusl`), and refactoring [static-haskell-nix](https://github.com/nh2/static-haskell-nix/) to use overlays properly. As well as upgrading to latest nixpkgs `master`.

* Using `pkgsMusl` somewhat works, but I had to disable its property that it disables dynamic libs (`.so` files completely), because otherwise `TemplateHaskell` doesn't work. I filed #61575 for this.
* Using `pkgsStatic` _should_ make cross compilation of static Haskell exes easier, once the other parts for that are ready (GHC and Cabal, as worked on by e.g. @Ericson2314).
* Unfortunately `pkgsStatic` creates ~3x larger Haskell executables currently, so some dead code elimination / symbol stripping doesn't seem to work.
* However, the nixpkgs upgrade (or something else I did? GHC or C toolchain upgrades?) made some normal `pkgsMusl` based executables significantly smaller:
  * `cachix` went from [14 MB](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406797021) to  11 MB
  * `dhall` went from [14 MB](https://github.com/dhall-lang/dhall-lang/issues/192#issuecomment-406134451) to 9.1 MB
  * `shellcheck` went from [5.7 MB](https://github.com/nh2/static-haskell-nix/commit/83032ba7feee1871035df44d40e6b38070a57e98) to 5.6 MB
  * `stack` did not change
  * `xmonad` went from [3.2 MB](https://github.com/nh2/static-haskell-nix/commit/83032ba7feee1871035df44d40e6b38070a57e98) to 3.1 MB
  * `pandoc` regressed from [39 MB](https://github.com/nh2/static-haskell-nix/commit/83032ba7feee1871035df44d40e6b38070a57e98) to 44 MB (this may also be new functionality)
