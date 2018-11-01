From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flyway: 5.1.4 -> 5.2.1
Date: Thu, 01 Nov 2018 19:02:30 +0000
Message-ID: <49609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49609
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Supersedes #48523 and make the tool actually runnable
Distribute only the community edition JARs which are the only ones under Apache 2.0 license
This also reduce closure size

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
```shell
$ nix path-info -S ./result
/nix/store/mh9vpyxw8068dxzdswj1yy29i5dfq90r-flyway-5.2.1          156906096

$ ./result/bin/flyway -v
Flyway Community Edition 5.2.1 by Boxfuse
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49609
base-commit: 5a5ef43b40210d8f93119656dd9fdabe9dfca3f7
