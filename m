From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] bower2nix 2.1.0 -> 3.0.1
Date: Sun, 27 Mar 2016 10:12:29 +0000
Message-ID: <14243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14243
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `bower2nix` and `fetch-bower` to fix some bugs ([release notes](https://github.com/rvl/bower2nix/releases/tag/v3.0.1)).

There is a new `buildBowerComponents` function which wraps `fetchBower` and makes it easier to use in a project.

I have also written some documentation.

cc @shlevy @rbvermaa @svanderburg 
###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip --against master"`.
  :question: Have run this, with a `Result in /run/user/1000/nox-review-5mnpj70p`. What is the expected output of `nox-review`?
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14243
base-commit: 8ffe6817134e6ccbad2cd1a69a420182649938cd
