From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sat, 17 Aug 2019 16:04:13 +0000
Message-ID: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The regular `python3` closure is pretty big, especially for non-interactive scripts.

Before:
```
$  du -sch (nix-store -qR (nix-build '<nixpkgs>' --no-out-link -A python3)) | sort -h
56K	/nix/store/mppjwxsqh2jfzsy06zqwpwra1dcn66f2-libffi-3.2.1
80K	/nix/store/g8al6vdf21mgfi5774qx6r6cil1j7zr8-bzip2-1.0.6.0.1
132K	/nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11
260K	/nix/store/lflh9l7j6v456xvk4sq8ax51pycz5l21-expat-2.2.7
344K	/nix/store/ji9kpgmbddkv2l2szzjfqinhja2322k0-xz-5.2.4
392K	/nix/store/f00sh4p25dcg3ywcr2hzj0wyb01hgyrn-readline-6.3p08
696K	/nix/store/1g2vh6nqpx630fz7dbgwds11b6q70wxk-gdbm-1.18.1
1.2M	/nix/store/ph2lq28vn677rs9ibxcffwgyd8rb0w04-sqlite-3.28.0
1.3M	/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23
3.6M	/nix/store/rngzs8bxnajzpwnkk4896gy9d5s525ic-openssl-1.0.2s
7.8M	/nix/store/2fxvx0vh4h6j6z09ihd2ifcpqsy7lw68-ncurses-6.1-20190112
29M	/nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27
57M	/nix/store/w7gsq8v86hni4ynaqgwwlnlny115ylng-python3-3.7.4
101M	total
```
After:
```
$ du -sch (nix-store -qR (nix-build '<nixpkgs>' --no-out-link -A python3Minimal)) | sort -h
56K	/nix/store/mppjwxsqh2jfzsy06zqwpwra1dcn66f2-libffi-3.2.1
80K	/nix/store/g8al6vdf21mgfi5774qx6r6cil1j7zr8-bzip2-1.0.6.0.1
132K	/nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11
260K	/nix/store/lflh9l7j6v456xvk4sq8ax51pycz5l21-expat-2.2.7
344K	/nix/store/ji9kpgmbddkv2l2szzjfqinhja2322k0-xz-5.2.4
1.3M	/nix/store/xfghy8ixrhz3kyy6p724iv3cxji088dx-bash-4.4-p23
29M	/nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27
56M	/nix/store/f3gzz8iqb4g07qxbcrg4sw14xpxindb4-python3-3.7.4
87M	total
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66762
base-commit: 609d408970362522c3b85ea5f903321247ed502f
