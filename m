From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.periods: init at 1.1
Date: Wed, 05 Feb 2020 06:40:29 +0000
Message-ID: <79255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79255
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add https://github.com/xocolatl/periods, which provides temporal querying and system-managed history tables for PostgreSQL 9.5+.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested some system-versioned tables on PostgreSQL 12.1, and they seemed to work fine.
```
psql -d dbname
CREATE EXTENSION IF NOT EXISTS periods VERSION '1.1' CASCADE;
GRANT USAGE ON SCHEMA periods TO username;
GRANT ALL ON ALL TABLES IN SCHEMA periods TO username;
```
cc @marsam @ggpeti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79255
base-commit: 6d046e1079601c38540d5eb67ce913632898605b
