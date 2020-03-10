From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Tue, 10 Mar 2020 18:45:50 +0000
Message-ID: <82270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add ```cups-pdf```, designed to produce PDF files in a heterogeneous network by providing a PDF printer on the central fileserver.

Notes from patched [fork](https://github.com/alexivkin/CUPS-PDF-to-PDF):

> How is this better than a Save-as-PDF or Print-as-file functionality in many GTK/QT interfaces?
>
> 1. You can do post-processing, for example choose pdf filename and saving location in a standard  file save dialog, and automatically open generated PDF.
> 2. Use PDF printing from non GTK/QT apps, like Wine
> 3. Provide consistent PDF printing experience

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82270
base-commit: 302ef60620d277fc87a8aa58c5c561b62c925651
