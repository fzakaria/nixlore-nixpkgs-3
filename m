From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed apparmor module issue #26463
Date: Sun, 15 Mar 2020 15:03:31 +0000
Message-ID: <82659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82659
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Making apparmor useful in NixOS by allowing apparmor-utils to work properly.
Fixing bug https://github.com/NixOS/nixpkgs/issues/26463 

###### Things done

The apparmor utils expect some configuration files to be present in /etc/apparmor and /etc/apparmor.d
Additionally all  paths beginnging with `/usr` in severity.db and logprof.conf have benn replaced by
`/nix/store/*` to make them viable under NixOS.
Two more options have been added mainly:
* `extraParserConfig`  
Append configuration lines to /etc/apparmor/parser.conf
* `extraLogConfig`  
Append configuration lines to /etc/apparmor/logprof.conf

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [  ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82659
base-commit: 5eb01e1a7fd83899dda592a4b4d01344ede9d6b2
