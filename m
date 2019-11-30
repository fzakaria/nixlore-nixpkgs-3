From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smlnj: 110.91 -> 110.95, add 64-bit support
Date: Sat, 30 Nov 2019 19:37:12 +0000
Message-ID: <74745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74745
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update package, use 64-bit support added in 110.94.
Also drop isDarwin check in `top-level/all-packages.nix` till darwin build is fixed.

I needed to patch `heap2exec` for it to run after installation; I filed an upstream bug [here](http://smlnj-gforge.cs.uchicago.edu/tracker/index.php?func=detail&aid=237&group_id=33&atid=215).

With these changes on `x86_64-linux` only 64-bit version is installed , though `smlnj` also supports simultaneous 32 and 64 bit installation. Would it be useful to add support for joint installation?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74745
base-commit: deecdeae30f1dcf8759b480b5ecab3a5b0194c41
