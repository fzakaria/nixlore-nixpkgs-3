From: "sonercirit" <sonercirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] adds nodejs_latest packages
Date: Tue, 21 May 2019 22:09:41 +0000
Message-ID: <61838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838
X-GitHub-Login: sonercirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Well, from what I've understand `nodejs` package is version locked to v8 for compatibility reasons, but this makes it hard for people who want to stay on the latest release. Current latest package is `nodejs-12_x` but after a while v13 will release and we will have a package called `nodejs-13_x` and most people will miss this update. So I propose `nodejs-latest` package definitions.

Thanks to @samueldr, @alexarice , @infinisil from IRC :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've tested these packages with the following:
```
cd into root of project
nix-build -A nodejs-latest
nix-shell -p nodejs-latest -I nixpkgs=.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61838
base-commit: a86fa90ff986336e422a97c64c4499b7822f1866
