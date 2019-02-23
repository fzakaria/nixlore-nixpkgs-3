From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitAndTools.transcrypt: add dependencies
Date: Sat, 23 Feb 2019 16:17:17 +0000
Message-ID: <56247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The transcrypt script had some hidden dependencies which I added.
It also writes some helper scripts to repositories it initializes, which have openssl, coreutils and awk as dependencies.
Until now, they simply took their dependencies from $PATH, which can fail if they aren't installed (as was the case on my system with openssl).
These helper scripts are only written once, which means any store paths in them wouldn't be updated - and as a consequence they would become outdated or even unavailable over time.
transcrypt has the guarantee that the encryption continues to work even if it isn't installed, which, if we want to uphold it, complicates the matter.
If we decide not to uphold that guarantee, pointers to the dependencies could be included in the transcrypt directory (as a form of forced runtime dependency) which the scripts could look up via the $PATH.
If we want to keep that guarantee, the situation is more complicated, ~~but I've created a patch that does so.
To work around the issue I have wrapped the helper scripts so they try and invoke nix-shell (if available) to add the required dependencies to their $PATH.~~
I decided I'd rather drop the guarantee but have the correct versions of packages instead of the latest from whatever channel is active, since those scripts are never shared with anyone and having transcrypt installed is necessary for some pretty essential operations, anyway.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56247
base-commit: 161122ffee8dd52ba61ff691e3ae7299d315b885
