From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging] pythonPackages.lxml: 4.3.3 -> 4.4.1, reduce closure size
Date: Mon, 21 Oct 2019 16:03:30 +0000
Message-ID: <71553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71553
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
was reducing the closure size and noticed it was out of date.

Looks like the dependencies were being passed through propagatedBuildInputs, which was causing a large closure bloat.
```
$ nix path-info -Sh ./result
/nix/store/mmfq7029d9ziawpl02grxz4jjfrklhwn-python3.7-lxml-4.3.3         160.5M
$ nix path-info -Sh ./result
/nix/store/4ig7nll10z63liiwbyhcmsy9c8yizmfz-python3.7-lxml-4.4.1         103.1M
```
roughly a 57MB savings :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

EDIT: and add myself as maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71553
base-commit: 5c388dcf85a44ef2825137cfcb283c99de89f530
