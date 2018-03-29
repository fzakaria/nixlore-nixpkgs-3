From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imapnotify: init at 0.4.1
Date: Thu, 29 Mar 2018 01:06:15 +0000
Message-ID: <38025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38025
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Goal: add the [imapnotify](https://www.npmjs.com/package/imapnotify) program, based on nodejs.

This is my first commit to nixpkgs, so I hope I did not make anything wrong. Basically, I just ran on my debian based system `nix-channel --update && nix-env -u node2nix`, I edited the `json` file in order to add imapnotify, and then I ran the script `./generate.sh`. Hope it's fine!

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS) ===> Not possible because no namespace on debian + not a multi-user install ?
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` ==> not enough memory, crash my system 
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38025
base-commit: 0e6ee9d2d814ca9dc0b48e6c15fa77dce19038ee
