From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] chrome/chromium: beta and dev fixes for release-17.03.
Date: Fri, 14 Jul 2017 18:26:46 +0000
Message-ID: <27390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27390
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/27241 chrome / chromium versions >= 59 are currently not functional on the release-17.03 branch. On release-17.03 this only impacts beta and dev variants. 
This is an attempt to backport, and adapt if necessary, a minimum set of changes from unstable to address the issue. 
I need to note that I'm quite new to Nix ecosystem and it's first time I'm working on chrome / chromium expressions, or anything related to those packages in general.
Rough overview of changes / commits as they currently stand:

Changes backported from unstable:

- 9872fb2 cherry-picked from unstable, introduces initial support for gtk3 in chrome / chromium.
- aa0654b cherry-picked from unstable, https://github.com/NixOS/nixpkgs/pull/26512
- 58d7712 Removes a patch that's no longer needed for 58.x.x.x, and breaks chromium build for 59.x.x.x. This has already been implemented in unstable as part of https://github.com/NixOS/nixpkgs/commit/74fd4de95679bddaae7c1c6c58432c5bc207fc41#diff-f286bd0559a1a8a82983af7fe0830d69L137 

Changes to adapt those to release-17.03:

- 1e95dcd - beta and dev variants would fail to build when using system versions of libxml2 / libxslt. This has been addressed in the commit referenced above (https://github.com/NixOS/nixpkgs/commit/74fd4de95679bddaae7c1c6c58432c5bc207fc41#diff-f286bd0559a1a8a82983af7fe0830d69L137) Unfortunately this required a manual bump of beta in `upstream-info.nix` as beta wouldn't build at all, either using system or bundled versions of the libraries.
- 7c661d1 - addresses issue of chrome / chromium not being able to save its settings. This one I'm unsure of as it seems unlikely this wouldn't have been caught in https://github.com/NixOS/nixpkgs/pull/26512 referenced above. And yet settings would be lost for me upon a restart of the programme without this change. I don't run a desktop environment such as GNOME which could be relevant, or perhaps it's related to some other changes that are present in unstable but not in release-17.03
- 517e23a - I suspect this isn't an issue on unstable, when resolving the `defaultIconTheme` attribute it may refer to either `gnome2.defaultIconTheme` or `gnome3.defaultIconTheme` depending on whether browser version is >= 59. Since on unstable all of them satisfy this condition it will always be `gnome3`, on release-17.03 where the stable version are 58.x.x.x.x it resolves to `gnome2.defaultIconTheme` attribute which doesn't exist.

`nixos/tests/chromium.nix` test passes for all chromium variants, brief user testing shows all browsers to be functional, and issues from https://github.com/NixOS/nixpkgs/pull/26512 appear to be addressed.

###### Things done

- [x] Tested using sandboxing  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)  on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27390
base-commit: 2d491aafd03246e505d96959c9af833293f24947
