From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k2pdfopt: Fix build and clean up
Date: Fri, 13 Sep 2019 21:16:46 +0000
Message-ID: <68705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68705
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`k2pdfopt` was broken by the upgrade to `tesseract` 4.1.0.

So, `k2pdfopt` is a pain to package. The upstream author included a bunch of directories like `tesseract_mod` which contain `.cpp` and `.h` files that are to be replaced in the source of the `tesseract` used to build `k2pdfopt`.

This commit changes the way we do this by extracting those changes into a few patches we can then apply on top of those dependencies. This should hopefully be more robust to incremental changes in these dependencies--and if there are conflicts it should be easier to resolve. Moreover, packages like `leptonica` and `mupdf` have CVE patches quite often--so it'd be nice if `k2pdfopt` can get those automatically as well.

This has been tested to build. I've also tried out `k2pdfopt` using the `tesseract` OCR engine on one of my example PDFs.

ZHF #68361 (should cherry-pick cleanly onto release-19.09. I've also tested that build as well)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

CC @bosu (and myself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68705
base-commit: 51bf5f4b3fa2434cb3df5049340c20c3189c42ec
