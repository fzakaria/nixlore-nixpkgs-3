From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx-sso: 0.16.1 -> 0.22.0
Date: Fri, 22 Nov 2019 19:28:57 +0000
Message-ID: <73929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73929
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
update nginx-sso

:warning: Note that I only tested that the binary ran (and I accessed it with a browser to see the login page). I don't use nginx-sso yet.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

❯ nix path-info -S /nix/store/jhl6867ax44dp8ijvzsw5s3gv5qiccjl-nginx-sso-0.16.1-bin
/nix/store/jhl6867ax44dp8ijvzsw5s3gv5qiccjl-nginx-sso-0.16.1-bin	   44707632

❯ nix path-info -S /nix/store/brcbzs0gq0k617q1q40c3ki1nxznccnr-nginx-sso-0.22.0-bin
/nix/store/brcbzs0gq0k617q1q40c3ki1nxznccnr-nginx-sso-0.22.0-bin	   51235376

###### Notify maintainers

cc @delroth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73929
base-commit: 0b0da4c944e34f2e90896cfe6f594e70bbf4eacd
