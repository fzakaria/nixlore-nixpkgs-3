From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Help fix quodlibet! (Doesn't find icons)
Date: Fri, 10 May 2019 01:03:13 +0000
Message-ID: <61219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61219
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Quodlibet music player [hasn't been building](https://nix-cache.s3.amazonaws.com/log/kg39z8vrd5fpqbj0hk1zar1d4qq6z554-quodlibet-4.2.1.drv).
I got [two of the 6 failing tests to pass](https://github.com/NixOS/nixpkgs/files/3164488/asdf.txt)
but the ones for icons still fail, and in fact adding `doCheck = false` and running it shows that the app has no icons.

Does anyone versed in gtk know why this is?

###### Motivation for this change
I like quodlibet and want it to work

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61219
base-commit: 95738ec72677b11c10e55c5083ed1451d5784e3b
