From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Thu, 31 May 2018 22:24:39 +0000
Message-ID: <41340.c393700544@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-393700544
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many dependencies are we talking here? I've worked with quite a few without error.

@ElvishJerricco 

* the top-level cabal file has 155 direct `build-depends`
* the `nix-shell`'s `ghc-pkg list` shows 330 total deps in the ghc-pkg database
* `COLLECT_GCC_OPTIONS` has 1790 `-L` flags (+200 chars that aren't `-L` flags)
  * deduplicating these `-L` flags ends up with 700 of them
  * each `-L` flag is 64 chars long on average
  * most have the form `/nix/store/hash...-haskelllibname-1.2.3/lib` but non-Haskell `buildInputs` are in here as well
  * deduplicated, there are ~330 different Haskell libraries with 2 `-L` entries each:
    * one for `/lib` and e.g. `/lib/ghc-8.2.2/tasty-0.11.3`
* 1790 `-L` entries * (65 chars + some spaces and quotes I stripped away in my grep) >= 128 K chars
