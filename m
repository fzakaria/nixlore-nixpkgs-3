From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shrink all-packages.nix
Date: Thu, 26 Apr 2018 15:06:11 +0000
Message-ID: <39561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39561
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I think everyone agrees that all-packages.nix has become too difficult to maintain. I hope we can look into moving some of it into separate files. My goal would be to get it to under 15,000 lines which is the max GitHub will display. Right now it is 21,380 lines. This is related to #39169.

### Easy changes
- [ ] Merge common "inherit (x)" uses
- [ ] Move "nixpkgs.windows" attribute to its own file
- [ ] Move "nixpkgs.linuxPackagesFor" to its own file
- [ ] Move "nixpkgs.tests" to its own file
- [ ] Get rid of legacy "emacsPackagesGen" stuff (emacsPackagesNg has replaced it)
- [X] Move some aliases to aliases.nix
- [ ] Move fetchFromGitHub to its own file.

### Hard changes
- [ ] Move "stdenv" stuff to its own stdenv-packages.nix file
- [ ] Get rid of overrides in all-packages.nix (#39515)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39561
