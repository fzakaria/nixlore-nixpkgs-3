From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-plugins: hashivim/vim-terraform: fix the filetypedetect autocmd
Date: Sat, 04 Jan 2020 19:34:50 +0000
Message-ID: <76950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76950
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm using this plugin, and I keep getting the following error at Vim startup
```
Error detected while processing /nix/store/37njws9gkfz3w5q1mm9kf3fcbd58lwqs-vimplugin-vim-terraform-2019-12-16/share/vim-plugins/vim-terraform/ftdetect/terraform.vim:                                                                                                           
line    2:                                                                                                                                                                                                                                                                       
E216: No such group or event: filetypedetect BufRead,BufNewFile *.tf
```
This issue used to block Vim's manifest generation, but that got fixed in https://github.com/NixOS/nixpkgs/pull/66536. That fix was a workaround though, this should fix that as well as Vim's startup.

Backporting https://github.com/NixOS/nixpkgs/pull/76845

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76950
base-commit: 54c9e1f53a75c470bf944696af7a34623297b9dc
