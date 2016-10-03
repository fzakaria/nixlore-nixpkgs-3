From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 03 Oct 2016 04:10:20 +0000
Message-ID: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dunst is a notification server, it should be run all the time :speech_balloon: 

I'm having some trouble getting this working. When I run the command listed in the unit file, it works just fine (with correct settings). However, when I start the unit, it immediately fails without any log output. Could someone with a bit more experience with user units take a look? [edit: this seems to have been fixed by adding `Type=dbus`]

Bumped into #7326 while creating this... might have to get around to fixing that if I can. 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- user level service
- modelled on redshift

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19183
base-commit: 1b255790b42e01791227d3b40b26bf690c09df6f
