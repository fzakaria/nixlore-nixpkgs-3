From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Teradici PCoIP Client: init at 3.9.0~dev11
Date: Sun, 10 Mar 2019 22:55:02 +0000
Message-ID: <57312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57312
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues:
1. I could not "unvendor" `libQt5Declarative.so.5.6.3` as I can't find it in any Nix package (see https://stackoverflow.com/questions/55071459/how-can-i-build-libqt5declarative-so) cc: @ttuegel @acowley
2. I cannot actually connect to an Amazon Workspace as I get this error: "The message is missing some content" (see https://communities.teradici.com/questions/10133/error-message-on-ubuntu-1604.html?childToView=10746#answer-10746)

Other than that, it's ready to roll :-)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57312
base-commit: b854767dac6c4ae2877734efcc9699daaebecaa4
