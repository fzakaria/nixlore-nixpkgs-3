From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Rely on XML_CATALOG_FILES variable for DocBook
Date: Sat, 07 Oct 2017 12:36:23 +0000
Message-ID: <30189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously DocBook DTD and XSL files were not added to XML_CATALOG_FILES variable, so the path had to be adjusted manually in the configuration script for each derivation if we did not want `xmllint` and `xsltproc` to download them from network.

I cherry picked this from [GNOME 3.26 PR](https://github.com/NixOS/nixpkgs/pull/29392) since it overloaded the hydra jobset there.

###### Things done

I successfully compiled flatpak and gnome-dictionary with the patched gtk-doc, the documentation was built without any attempts to access network. The other modified packages also built without any problem.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @pSub (`gtk_doc`), @edolstra (`docbook_xsl`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30189
base-commit: 2c9c04fe47474fcdfad76b74947bcec99e11c14e
