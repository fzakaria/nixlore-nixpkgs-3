From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Thu, 15 Mar 2018 09:02:39 +0000
Message-ID: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Due to inherent impurity in qmake (actually, glibc), it depends on `/bin/sh` to provide certain non-POSIX commands (qmake uses `command -v <tool>` to find tools like `moc`, you can find details at #36903). I've decided that it should be better to remove this impurity by forcing qmake to use version of glibc that has all references to `/bin/sh` replaced with essentially `${pkgs.bash}/bin/sh`.

I've build most of Qt stuff with this change with no problems.

This change should also help with some Qt package failures at #36453 (18.03 ZHF).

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37082
base-commit: 2e7577c99b53357ba3f0076d808e83273394b70a
