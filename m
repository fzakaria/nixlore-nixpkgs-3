From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.python-dotenv: 0.10.2 -> 0.10.3
Date: Tue, 25 Jun 2019 18:31:34 +0000
Message-ID: <63778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed this was broken while doing a nix-review of another package, so I updated it as well.
```
builder for '/nix/store/g4i52p8cfidrlvvbwk8f80xir8r89njr-python3.7-python-dotenv-0.10.2.drv' failed with exit code 1; last 10 log lines:
      import pytest
  ModuleNotFoundError: No module named 'pytest'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

$ nix path-info -Sh ./result/
/nix/store/wwf9j8h34sfwlmk26ysf68aikd7yf3sj-python3.7-python-dotenv-0.10.3        99.8M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63778
base-commit: b88ac050bda46b630b85fe91f273f966199fbca3
