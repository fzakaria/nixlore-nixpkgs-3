From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript-0.10.7 fix dependences
Date: Wed, 22 Feb 2017 09:41:54 +0000
Message-ID: <23036.c281618816@nixpkgs.nixlore.dev>
In-Reply-To: <23036@nixpkgs.nixlore.dev>
References: <23036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23036#issuecomment-281618816
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the current build of purescript in Nixpks works as follows:

1. Create an `overrideScope` for `purescript` in `configuration-common.nix` and pass the appropriate versions of the required libraries. Since those versions don't exist in Nixpkgs yet, it's easiest to conjure them up as `aeson = callHackage "aeson" "0.11.3.0" {}`, etc.

2. Test the build. If other version conflicts surface, them the override has to be extended.

3. Once the build works, add all new library versions to the `extra-packages` section in `configuration-hackage2nix.yaml` (and make sure to add a comment saying that you're adding them because of purescript version x.y.z).

4. Run `hackage2nix` to re-generate the package set. The script update-nixpkgs.sh can be used as an example of how that tool is run and what inputs it needs. If you don't want to bother, just push the changes in `configuration-hackage2nix.yaml` to `master` or to `haskell-updates` in my Nixpkgs fork and wait for the automatic process to re-generate the package set for you.

5. Edit the `overrideScope` to refer to packages by their proper attribute names rather then using `callHackage` and push the change.
