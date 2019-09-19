From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtcreator: use Qt mkDerivation
Date: Thu, 19 Sep 2019 08:11:05 +0000
Message-ID: <69082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69082
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix runtime error:
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

References #65399.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```bash
$ nix path-info -Sh /nix/store/3j51l64vmpldw7rmz82wnbw6yirk8pd9-qtcreator-4.9.1
/nix/store/3j51l64vmpldw7rmz82wnbw6yirk8pd9-qtcreator-4.9.1	   1.6G
$ nix path-info -Sh /nix/store/8nfkfnzh6nk5223imr31fbylzc7hbpxk-qtcreator-4.9.1
/nix/store/8nfkfnzh6nk5223imr31fbylzc7hbpxk-qtcreator-4.9.1	   1.7G
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @akaWolf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69082
base-commit: b9ba391469f548c83984b9aa10678a7f11fc9362
