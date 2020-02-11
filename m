From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 11 Feb 2020 23:55:06 +0000
Message-ID: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Oftentimes arguments in package declarations are misspelled, leading to errors like
```
error: anonymous function at /home/infinisil/src/nixpkgs/pkgs/tools/text/ripgrep/default.nix:1:1
  called without required argument 'fetchFromGithub', at /home/infinisil/src/nixpkgs/lib/customisation.nix:69:16
```
which doesn't give any indication as to what the correct attribute is. Well with this change it does! The error now is
```
error: Function in /home/infinisil/src/nixpkgs/pkgs/tools/text/ripgrep/default.nix 
  called without required argument "fetchFromGithub", 
  did you mean "fetchFromGitHub" or "fetchFromGitLab"?
```
Which imo, is pretty damn fancy!

The implementation searches through all attributes in `pkgs` for one with a [Levenshtein distance](https://en.wikipedia.org/wiki/Levenshtein_distance) of 2 or less, catching most misspellings. Had to jump through some hoops to make this fast though.

Ping @alyssais @capsensitive @worldofpeace @Synthetica9 @roberth @Profpatsch

Better alternative to changes like https://github.com/NixOS/nixpkgs/pull/79854

###### Things done

- [ ] Wrote tests
- [x] Checked how this influenced performance (it shouldn't influence it much, since in the working case not much extra is done). <- That's correct, see https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586723868

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79877
base-commit: fd02a092d28cfc9179dd43b5296d2a1e003def38
