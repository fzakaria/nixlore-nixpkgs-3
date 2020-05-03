From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.vim-go: set g:go_bin_path to work with pure nix-shell
Date: Sun, 03 May 2020 04:46:52 +0000
Message-ID: <86626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86626
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- It requires gopls, but it's missing because it's no longer provided by gotools.
- It was relying on PATH to find the Go compiler. I've made an update to the plugin so it relies on g:go_bin_path when calling system() or when starting a job. I've filed a pull request upstream to fix this: https://github.com/fatih/vim-go/pull/2876

**Note** My patch upstream works for Linux but will definitely break Windows support. I'm not sure we have any Windows use case for this.

Test NeoVim
```
nix-shell -I nixpkgs=. \
	--pure \
	-p which \
	-p 'with import <nixpkgs> {}; neovim.override { configure = { vam.pluginDictionaries = [ "vim-go" ]; }; }' \
		--run 'cd /path/to/project; export GOPATH=/path/to/gopath; vim main.go'
```
Test Vim
```
nix-shell -I nixpkgs=. \
	--pure \
	-p which \
	-p 'with import <nixpkgs> {}; vim_configurable.customize { name = "vim"; vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; { start = [ vim-go ]; }; }' \
		--run 'cd /path/to/project; export GOPATH=/path/to/gopath; vim main.go'
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86626
base-commit: ceb5d5a0efb4b0e6405ad1056b2166667483dbf9
