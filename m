From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spidermonkey-1.8.5: revert to gcc7
Date: Sat, 14 Sep 2019 04:50:16 +0000
Message-ID: <68765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68765
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When compiling with gcc >= 8.3, a number of errrors about a number of
`asm volatile` declarations are thrown.  Rather than modifying the
source to remove the superfluous volatile declaration (as suggested in
https://wiki.gentoo.org/wiki/Gcc_9_porting_notes/asm_volatile), just
continue to compile with gcc7.

###### Motivation for this change

Build is broken, as visible in https://nix-cache.s3.amazonaws.com/log/jkk5bqls09x6ppdrl33j5bqyl7c4vcvy-spidermonkey-1.8.5.drv

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68765
base-commit: 3243c157a37310fe93f77f3d1f0d54158386fd66
