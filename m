From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sshfs: add ssh program to the environment
Date: Sun, 13 Oct 2019 09:45:33 +0000
Message-ID: <71072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71072
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

sshfs calls the "ssh" program, without it being in the closure. For me, this makes the "sftp" plugin of kdeconnect work.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  6 package were build:
- backintime-common (sshfsFuse)
  - kdeconnect (sshfsFuse)
  - rmount (sshfsFuse)
  - sshfs (sshfsFuse)
  - telepresence (sshfsFuse)
  - x2goserver (sshfsFuse)

###### Notify maintainers

cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71072
base-commit: 132413ed21b7872ee3a5c44f2fc2dba69c094a0d
