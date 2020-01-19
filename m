From: "jm-g" <jm-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Pr scala out dir cleaned
Date: Sun, 19 Jan 2020 19:10:19 +0000
Message-ID: <78042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78042
X-GitHub-Login: jm-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The changed scala packages put text files like LICENCSE and NOTICE into their root directory.  They should not be there to avoid clashes between packages.

###### Things done

Changed the install phase of scala, scala_2_12, and scala_2_11 to move those files to $out/share/doc/scala. scala_2_10 is unchanged since it has way more files in $out which should not be there imho. And I am not sure where to put them.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78042
base-commit: 5ed3474ca5d80840bdeeb5e6072a846eecf8cabb
