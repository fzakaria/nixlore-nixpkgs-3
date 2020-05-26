From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 1password: 0.10.0 -> 1.0.0
Date: Tue, 26 May 2020 10:45:34 +0000
Message-ID: <88933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88933
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From their release notes:

In this release, we add the ability to choose which fields are returned by "get item". When a single field is requested, its data is returned as a simple string. For multiple fields, data is returned in a JSON object or in CSV format.

New:

- You can specify which fields are returned by "get item" with the "--fields" and "--format" flags.
- You can customize the "--generate-password" option for "create/edit item". Use a password recipe to specify the length and characters included.

Improvements:

- Using "reactivate" on an active user no longer returns an error.
- Various error messages have been clarified.

Fixed:

- Fixed a panic caused by using "--shorthand" when signing in after the first time.
- Fixed problem where session files could become corrupted when running multiple "op" commands concurrently.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88933
base-commit: 9ed9140cc6c1bffd2af090989bab144689f2cd41
