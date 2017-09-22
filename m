From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] CONTRIBUTING.md: mention that the meta.license and meta.maintainers attributes must be set
Date: Fri, 22 Sep 2017 13:27:34 +0000
Message-ID: <29668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29668
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

So I've been reviewing a few PRs recently and I found that it's actually fairly common for these attributes to be left out (for PRs adding new packages). I know that CONTRIBUTING.md already has a link to the nixpkgs manual which mentions these attributes, but I felt that maybe these two lines could be added to CONTRIBUTING.md directly as well, seeing as though people seem to omit them from time to time?

The manual does say that a maintainer must be set, but I don't think the manual explicitly mentions that a license attribute *must* be set. However, even if the manual doesn't say a license must be set, I believe it's good form to require it for all packages (hence the line about `meta.license`), thoughts? For example, even if a package does not have a license, it can just be assumed to be nonfree (because I believe that's legally the case in basically all parts of the world?), and therefore have a license attribute `stdenv.lib.licenses.unfree`.

Just to clarify, obviously `meta` attributes are optional, but I'm talking about when a package is to be added to this nixpkgs repository.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29668
base-commit: 28cd0f240a0fc73e579899adb9a6296adf3bd761
