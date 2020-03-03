From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] howard-hinnant-date: allow access to zoneinfo
Date: Tue, 03 Mar 2020 06:44:34 +0000
Message-ID: <81594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81594
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the situtation where, if `/usr/share/zoneinfo` was
inaccessible/didn't otherwise exist, `howard-hinnant-date` would
download and drop a `~/Downloads/tzdata` directory containing some
timezone information from IANA [1]. To avoid this, we make use of the
`tzdata`'s `zoneinfo`, preventing the dropping of random directories and
files.

[1] https://data.iana.org/time-zones/releases/tzdata2019c.tar.gz

###### Motivation for this change

This was discovered after a brief conversation on IRC with @lovesegfault who noticed `~/Downloads/tzdata` was being created by... *something*. It was traced back to the Waybar from nixpkgs -- I could not reproduce with a Waybar built from source on my non-NixOS system, but `nix-shell -p waybar --run waybar` reproduced the issue perfectly.

Because howard-hinnant-date hardcodes the default timezone path to `/usr/share/zoneinfo`, we have to patch it to point to the `zoneinfo` directory of `tzdata` (and obviously enable the use of this "system tz db" to avoid downloading one).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (courtesy of @lovesegfault)
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Sorry to the unrelated reviewers requested -- I had originally touched `Waybar`, but that was unnecessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81594
base-commit: 2148a154c627845194217bb9886d24268052d9b4
