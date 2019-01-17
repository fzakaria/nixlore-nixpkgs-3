From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mysql: fix option `ensureDatabases`
Date: Thu, 17 Jan 2019 18:16:56 +0000
Message-ID: <54197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54197
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The database name needs to be quoted in case it contains special characters so the MySQL service does not fail to start.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- <s>Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))</s>
- <s>Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`</s>
- <s>Tested execution of all binary files (usually in `./result/bin/`)</s>
- <s>Determined the impact on package closure size (by running `nix path-info -S` before and after)</s>
- <s>Assured whether relevant documentation is up to date</s>
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54197
base-commit: 9aa46aedfeb02b5aad7c91365a993c11776ef398
