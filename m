From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Tue, 07 Mar 2017 23:25:55 +0000
Message-ID: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Move away from an outdated package and fetch content directly from IANA
- Align the attribute name with the package name for clarity

Some time ago I push a quick PR to fix the source of the old `iana-etc` package : see #23167 
When looking at it I realised NixOS relied on an outdated package that does not seem maintained anymore. The last version is from 2008-MAR-05.
Present `/etc/services` and `/etc/protocols` content is just as old as this package and probably incomplete/outdated.

This PR propose to fetch the information directly from IANA.
Truth be told, this is heavily inspired by what Arch does.

As an added bonus, this PR rename the attribute name to `iana-etc` instead of iana_etc. For clarity it seems proper to align attr and pkg name.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/23621
base-commit: 91debcb482b0b6b6b8ce017d3d22eefdc90092a7
