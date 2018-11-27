From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtiff: 2018-11-04 -> 4.0.10
Date: Tue, 27 Nov 2018 10:16:31 +0000
Message-ID: <51105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51105
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Security updates (#49786)

This is a followup to #49860 that switches back to a released version, and updates to 4.0.10 to fix `CVE-2018-18661`.  The Debian patchset that we applied prior to #49860 ([link][deb]) doesn't contain any security updates or bugfixes (just a typo fix, see [here][debpatches]), so I didn't re-add those.

[deb]: https://github.com/andrew-d/nixpkgs/blob/4596251dd194cb34c83f02c152800deb7deb9f21/pkgs/development/libraries/libtiff/default.nix#L14-L24
[debpatches]: https://sources.debian.org/patches/tiff/4.0.10-2/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @ckauhaus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51105
base-commit: dc8aca448d0570ade231f92272c4453bc9837fc9
