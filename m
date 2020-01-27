From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [19.09] chromium: 79.0.3945.88 -> 79.0.3945.130 (backport)
Date: Mon, 27 Jan 2020 13:14:58 +0000
Message-ID: <78603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78603
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~We can either skip https://github.com/NixOS/nixpkgs/pull/78022 and focus on this PR or merge the older PR for `79.0.3945.117` first.~~

This is a backport of https://github.com/NixOS/nixpkgs/pull/78584 and also cherry-picks a fix for the AArch64 build (which is currently failing on 19.09: https://hydra.nixos.org/build/110325603).

| platform | attribute | status | tester |
| --- | --- | --- | --- |
| x86_64 | chromium | :heavy_check_mark:   | @primeos |
| x86_64 | nixosTests.chromium | -  | @primeos |
| x86_64 | google-chrome | :heavy_check_mark:   | @primeos |

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78603
base-commit: 299fbcbb8b59a7d3f88d4b018dcee34ed59ee45a
