From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix CUPS socket path to be default /var/run/cups/cups.sock
Date: Fri, 23 Feb 2018 11:12:14 +0000
Message-ID: <35390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35390
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hopefully fixes https://github.com/NixOS/nixpkgs/issues/34963, closes https://github.com/NixOS/nixpkgs/pull/35190.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested with `tests.printing.x86_64-linux`. `lpstat -H` points to `/var/run/cups/cups.sock` now.`

@gnidorah Can you remember any other applications with broken printing besides Chromium? It'll help to generate less heat from my machine :D

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35390
base-commit: 33115bde4be9dfb0ad4781c3ea1494f2f6b4e7a8
