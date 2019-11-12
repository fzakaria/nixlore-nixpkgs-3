From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules/vsftpd: Add virtual users support
Date: Tue, 12 Nov 2019 18:27:11 +0000
Message-ID: <73300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73300
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a virtual user system based around pam and a Berkeley
user database.

I took advantage of this PR to remove the `preStart`-based state files management in favor of a native systemd-based one. I can remove this nitpick if necessary. (tested that part manually as well).

###### Things done

Updated the vsftpd module to provide a pam_db-based auth system for virtual users.

Tested/Using this setup on my personal FTP server.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peterhoeg @7c6f434c @fpletz  (based on latest VSFTPD merged PRs)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73300
base-commit: 0ae46ca265f68e87f12b75d9465360293345ec99
