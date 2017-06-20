From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] languagetool: fix arguments passing
Date: Tue, 20 Jun 2017 19:29:50 +0000
Message-ID: <26729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26729
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Correctly support arguments in scripts.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested locally:
```sh
[22:28] igor@nixos-pc nixpkgs (languagetool) [nix-shell] ✗ (1) % languagetool-commandline --version
LanguageTool version 3.7 (2017-03-27 10:50)
[22:29] igor@nixos-pc nixpkgs (languagetool) [nix-shell] % languagetool-commandline --list
ast-ES Asturian
be-BY Belarusian
br-FR Breton
ca-ES Catalan
ca-ES-valencia Catalan (Valencian)
da-DK Danish
de German
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26729
base-commit: 14a320ace869a5f1eba3b2e26441e8b62802267e
