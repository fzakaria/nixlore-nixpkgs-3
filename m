From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texlive.bin.dvisvgm: fix
Date: Mon, 09 Dec 2019 04:09:58 +0000
Message-ID: <75335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75335
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes: #75070

###### Things done

Tested:
```bash
cat > mwe.tex <<EOF
\documentclass{article}
\begin{document}
  mwe
\end{document}
EOF
nix-shell -I nixpkgs=`pwd` -p 'texlive.combined.scheme-medium' --pure --run  'latex mwe.tex && dvisvgm mwe.dvi -n -b min -o mwe.svg'
nix-shell -I nixpkgs=`pwd` -p 'texlive.combined.scheme-medium' --pure --run  'pdflatex mwe.tex && dvisvgm -P mwe.pdf -n -b min -o mwe.svg'
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75335
base-commit: e440653767279c6a39b96dda919fde5058a5e99b
