From: "mulderr" <mulderr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oracle-instantclient: add optional odbc support
Date: Sat, 01 Apr 2017 12:23:02 +0000
Message-ID: <24530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24530
X-GitHub-Login: mulderr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Oracle instant client derivation does not currently provide ODBC support. This PR adds optional support for ODBC via `odbcSupport` flag. The flag is disabled by default because not all people will use ODBC and it requires manual download of yet another file from Oracle website. There should be no change to the default behavior of the package.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24530
base-commit: fcb9f443750ce8c41a229818a2968d5dc4ec2e4d
