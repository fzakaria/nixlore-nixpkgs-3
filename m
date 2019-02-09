From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cocoapods: 1.5.3 -> 1.6.0
Date: Sat, 09 Feb 2019 04:34:35 +0000
Message-ID: <55471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55471
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #55458.
Fixes #55461.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

When testing `./result/bin/`, there's a binary `sandbox-pod` that actually fails with the error
```
sandbox-exec: execvp() of '/nix/store/4r5mfkcgjabzc1k6qbdjbmyqa2kzvnr1-cocoapods-1.6.0/lib/ruby/gems/2.5.0/gems/cocoapods-1.6.0/bin/pod' failed: Operation not permitted
```
But this same error occurs with the current v1.5.3. I'm tempted to say we should stop vending `sandbox-pod` as a binary since it doesn't seem to work, but that's not actually related to this version update.

/cc @peterromfeldhk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55471
base-commit: 86c39d353383c6561479a6970bc605f10578f3e1
