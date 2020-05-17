From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sun, 17 May 2020 09:53:19 +0000
Message-ID: <88012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Webrowser is, as its name suggests, a web browser. It is actually my first derivation, so mistakes could have been done. I made it as sort of training, but since it works I'm motivated to publish it here and to try to maintain it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Additionnal notes
Note that I am also not very used to git and Github.
This derivation was built using Github Actions, and ran on NixOS. The build can take a long time, on Github Action it was usually between 1h30 and 2h.
I removed the commit history, since I had 60 commit with many many useless ones to trigger Github Actions, and because I've heard that we should do that to clean the nixpkgs commit history.

Important : there is a withGTK3 option, but when I tested it the package was built using GTK2. I will maybe try to solve this issue, but it isn't a priority to me, so I'm already opening a PR.
EDIT : removed the withGTK3 option, as said above I will maybe implement it later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88012
base-commit: 77dddf6a9d85c5e4e602daf2ef8579ef735157ff
