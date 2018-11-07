From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtiff: 4.0.9 -> 2018-11-04
Date: Wed, 07 Nov 2018 07:19:05 +0000
Message-ID: <49860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49860
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This includes a bunch of security fixes (#49786), and mimics [what Debian has done][1] in moving to a git snapshot instead of a released version + backported security patches.

[1]: https://metadata.ftp-master.debian.org/changelogs//main/t/tiff/tiff_4.0.9+git181026-1_changelog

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

(there don't appear to be any maintainers for `libtiff` to cc)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49860
base-commit: 424c38b92a7f909c695f93a18f72d023acd59953
