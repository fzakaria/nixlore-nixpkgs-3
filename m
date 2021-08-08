From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Sun, 08 Aug 2021 10:34:10 +0000
Message-ID: <28910.c894776793@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-894776793
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pack 10 or 20 per round. Treewide modifications don't need to be so treewide.

if you have a look at the latest PRs you see improvements. I hope that is okay for everybody.

this issue progressed very well in the last weeks, due to the nice help reviewers provided to me.

i am currently short on time. So I hope someone else is interested in closing this issue and could continue the work.

the current progress:
```
$ rg 'phases = ' pkgs/ --files-with-matches | wc -l
67
```
could someone tell where `phases = ...` is wanted? or is the goal to remove it in the future?
the remaining packages with `rg 'phases = ' pkgs/ --files-with-matches | sort`:
```
pkgs/applications/blockchains/whirlpool-gui/default.nix
pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
pkgs/applications/editors/emacs/elisp-packages/org-mac-link/default.nix
pkgs/applications/editors/emacs/elisp-packages/perl-completion/default.nix
pkgs/applications/editors/emacs/elisp-packages/rect-mark/default.nix
pkgs/applications/graphics/gimp/plugins/default.nix
pkgs/applications/graphics/sane/config.nix
pkgs/applications/misc/googleearth/default.nix
pkgs/applications/misc/kdbplus/default.nix
pkgs/applications/misc/minergate-cli/default.nix
pkgs/applications/misc/minergate/default.nix
pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
pkgs/applications/office/ib/controller/default.nix
pkgs/applications/office/ib/tws/default.nix
pkgs/applications/office/moneyplex/default.nix
pkgs/applications/science/logic/tlaplus/tlaps.nix
pkgs/applications/science/logic/tlaplus/toolbox.nix
pkgs/applications/science/logic/why3/with-provers.nix
pkgs/applications/science/math/mathematica/10.nix
pkgs/applications/science/math/mathematica/11.nix
pkgs/applications/science/math/mathematica/9.nix
pkgs/applications/science/programming/plm/default.nix
pkgs/applications/version-management/mercurial/default.nix
pkgs/build-support/emacs/elpa.nix
pkgs/build-support/fetchgx/default.nix
pkgs/build-support/fetchmavenartifact/default.nix
pkgs/build-support/mkshell/default.nix
pkgs/build-support/release/default.nix
pkgs/build-support/release/maven-build.nix
pkgs/build-support/replace-secret/replace-secret.nix
pkgs/build-support/rust/fetchCargoTarball.nix
pkgs/build-support/rust/sysroot/default.nix
pkgs/build-support/src-only/default.nix
pkgs/build-support/templaterpm/default.nix
pkgs/build-support/trivial-builders.nix
pkgs/build-support/vm/default.nix
pkgs/build-support/vm/test.nix
pkgs/development/beam-modules/fetch-hex.nix
pkgs/development/beam-modules/fetch-rebar-deps.nix
pkgs/development/compilers/aliceml/default.nix
pkgs/development/compilers/intel-graphics-compiler/default.nix
pkgs/development/compilers/rust/rust-lib-src.nix
pkgs/development/compilers/rust/rust-src.nix
pkgs/development/haskell-modules/generic-builder.nix
pkgs/development/haskell-modules/make-package-set.nix
pkgs/development/java-modules/build-maven-package.nix
pkgs/development/java-modules/m2install.nix
pkgs/development/python-modules/buildbot/default.nix
pkgs/development/python-modules/deskcon/default.nix
pkgs/development/tools/build-managers/bloop/default.nix
pkgs/development/tools/neoload/default.nix
pkgs/development/tools/ocaml/omake/0.9.8.6-rc1.nix
pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
pkgs/games/andyetitmoves/default.nix
pkgs/games/vessel/default.nix
pkgs/games/worldofgoo/default.nix
pkgs/misc/cups/drivers/canon/default.nix
pkgs/misc/my-env/default.nix
pkgs/misc/source-and-tags/default.nix
pkgs/os-specific/darwin/apple-source-releases/IOKit/default.nix
pkgs/os-specific/darwin/apple-source-releases/mDNSResponder/default.nix
pkgs/os-specific/darwin/apple-source-releases/objc4/default.nix
pkgs/os-specific/darwin/apple-source-releases/Security/boot.nix
pkgs/stdenv/darwin/default.nix
pkgs/test/haskell/shellFor/default.nix
pkgs/test/stdenv-inputs/default.nix
```
