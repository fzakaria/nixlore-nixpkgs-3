From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate Hackage/LTS nix expressions on the fly rather than have them in the repo
Date: Tue, 12 Jul 2016 14:21:13 +0000
Message-ID: <16130.c232062508@nixpkgs.nixlore.dev>
In-Reply-To: <16130@nixpkgs.nixlore.dev>
References: <16130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16130#issuecomment-232062508
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, I like this solution: 

> Regarding import-from-derivation, we could allow substitution in read-only mode. So if `nix-env -qa` encounters `import autoHackageSrc`, and the output of `autoHackageSrc` exists in the binary cache, it would be downloaded.

`hydra.nixos.org` would build "auto-haskell.nix"  just like any other derivation, and once it has built that derivation, the rest of Nixpkgs can import it (on `hydra.nixors.org`), too.

The only complication is that we don't have one big fat "auto-haskell.nix" file, but instead we have several hundred small "cabal2nix-foo-x.y.nix" files, where "foo" is some Haskell package and "x.y" is some version number. To get all those files realized, we would have to assign a proper attribute to each of those expressions so that `packagePlatforms` discovers and builds it. This is not nearly as nice as the case where users can instantiate Haskell build expressions on the fly by writing `callHackage "foo" "1.0" {}` whereever they please. Unfortunatey, Hydra would not find those derivations and consequently would never build them.
