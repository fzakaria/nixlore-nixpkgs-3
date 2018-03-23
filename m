From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: use stable tree
Date: Fri, 23 Mar 2018 09:49:31 +0000
Message-ID: <37692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37692
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes a bug with changed qemu network interface names and also generally
should be preferred to using a release tag. It seems we were doing systemd the wrong way all this time! There is a [stable tree](https://github.com/systemd/systemd-stable/) which we didn't use at least for v237 and v230 (I think never!).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also patches should be cherry-picked from it to our fork from time to time (I've documented it).

@fpletz probably we should rename current tree `nixos-v238-old` and name mine new one `nixos-v238`, or we can just force-push.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37692
base-commit: 0b7a3308b71d198860104704f3133ac93ce7246e
