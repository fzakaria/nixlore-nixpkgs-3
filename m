From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Fri, 20 Sep 2019 03:24:02 +0000
Message-ID: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	modified:   maintainers/maintainer-list.nix
	new file:   pkgs/applications/editors/vim/vimacs.nix
	modified:   pkgs/misc/vim-plugins/generated.nix
	modified:   pkgs/misc/vim-plugins/overrides.nix
	modified:   pkgs/top-level/all-packages.nix

###### Motivation for this change

vimacs is a vim-based editor with emacs key bindings

It is both a plugin as well as a wrapper around vim.  The wrapper is needed to set up vim as a modeless editor.

For the nix derivation, I've added the RTP and overrides to the wrapper commands allowing users to find this usable without any complex customization in vimrc.  This should let it co-exist happily with the original vim they are using.

I've tested vimacs (vm) and gvimacs (gvm) on both darwin and Linux built with --pure.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69130
base-commit: 728188794e6ce021948697c967318934907d67fa
