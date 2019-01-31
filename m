From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taffybar: Remove strictDeps and restore overrideAttrs
Date: Thu, 31 Jan 2019 12:05:28 +0000
Message-ID: <54989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54989
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get rid of now-unnecessary overrides for strictDeps and pkgconfig gtk3, restoring overrideAttrs.

taffybar still does not compile because the current Hackage release does not support `gi-gdkpixbuf > 0.16` but should be fine with the next release, eg. this overlay builds, or one that downgrades gi-gdkpixbuf:
```
  haskellPackages = with self.haskell.lib; super.haskellPackages.extend (hself: hsuper: {
    # Supports gi-gdkpixbuf 2.0.18
    taffybar = if !(hsuper.taffybar.version == "3.1.1")
    then "taffybar overlay out of date"
    else (
      hsuper.taffybar.overrideAttrs (oa : {
        src = self.fetchFromGitHub {
          owner = "taffybar";
          repo = "taffybar";
          rev = "e382599358bb06383ba4b08d469fc093c11f5915";
          sha256 = "0qncwpfz0v2b6nbdf7qgzl93kb30yxznkfk49awrz8ms3pq6vq6g";
        };
      })
    );
  });
```
cc @puffnfresh so you can confirm that it's safe to get rid of strictDeps now. :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54989
base-commit: f94e0252f387c644bd28d62401b7d7470fb45eca
