From: "bessonm" <bessonm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mvn: Wrap mvnDebug for convenience
Date: Fri, 15 May 2020 14:58:54 +0000
Message-ID: <87894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87894
X-GitHub-Login: bessonm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/NixOS/nixpkgs/pull/65278

Since maven 2.0.8, it is shipped with a debugger, mvnDebug, which is sometimes useful.
Wrapping it is more convenient for use, instead of looking for it in the nix store.

###### Things done

- Built on :
   - [x] NixOS
   - [ ] macOS

- Tested : 
- [x] Tested using **nix-env -f ~/sources/nixpkgs/ -iA maven**, then calling mvnDebug.


- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87894
base-commit: df928fafd47a6a6f446322d6e1545a71bb965fc6
