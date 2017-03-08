From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: ghcjs packages: fix ghcjs-dom-jsffi with newer Cabal
Date: Wed, 08 Mar 2017 15:25:02 +0000
Message-ID: <23615.c285071131@nixpkgs.nixlore.dev>
In-Reply-To: <23615@nixpkgs.nixlore.dev>
References: <23615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23615#issuecomment-285071131
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it works, I'm not sure why it wouldn't but I can explain what happens.
This is just a setup dependency, which means there won't be any diamond style dependency conflicts, the package doesn't care with which Cabal version it was build, after the fact.
We do this in [other places](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix#L43) but the `override` way doesn't work here because `Cabal` is not an explicit dependency.
Generally user package-db entries take precedence over distribution package-db entries and newer packages versions take precedence over older. So even if there is a `Cabal` in the distribution (which won't be the case after #23614) the one we pass here will be selected and if there is an older one in the user package-db (there will be after #23614), it will be selected, since it is newer. So it all works out.

What isn't quite correct here, is that Cabal is added to `libraryHaskellDepends` it should be `setupHaskellDepends`. At the moment it makes no difference, but I will change it, quickly.

By user package-db I mean the one we construct and pass explicitly, not some literal user package-db.
