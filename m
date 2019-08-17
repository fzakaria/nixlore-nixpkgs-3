From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/utils: use removePrefix in escapeSystemdPath
Date: Sat, 17 Aug 2019 15:18:40 +0000
Message-ID: <66761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66761
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was in the process of creating my own escaping function, when I discovered that something like this was already in master. While I'm not sure whether half-handingly reimplement removePrefix has any performance benefits that were forgotten to document, it seems to make more sense to implement it that way.

###### Things done

Only tested using nix-repl. Are there tests for this hidden somewhere?

For my own function, knowing about the incompleteness of the replacement table, I used the following assertion function taken from [here](https://github.com/systemd/systemd/blob/ad16158c10dfc3258831a9ff2f1a988214f51653/src/basic/unit-name.c#L19)
```
isValidUnitName = name: (builtins.match "[a-zA-Z0-9:_.\\-]+" name) == [];
```
Something like this would allow to check if a user gives input that is incorrectly escaped and return with a proper error message saying that the escaping function has to be improved, but I have no idea how to validate that globally and with an acceptable performance.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers
Could not find a maintainer, so
cc @wkennington as the last one who touched that part.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66761
base-commit: 1f2b0f6e3e77b436fc1fc6e339848eefdcfabb58
