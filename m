From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] josm: fix package
Date: Fri, 08 May 2020 10:52:04 +0000
Message-ID: <87254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87254
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changelog:
* darwin: use official MacOS package
* darwin: don't install .desktop file
* linux: use .desktop file from upstream svn repo
* linux: install man file, hicolor icons
* linux: added `-Djosm.restart=true -Djava.net.useSystemProxies=true` flags
* linux: make it possible to override jre (`jre = jdk11` is default)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
 * linux (+217 KB)
```sh
$ nix path-info -S ./result
/nix/store/29lmrxwv12h8kaxg91jqksjm99b0piin-josm-16239	1165843352
$ nix path-info -S ./result
/nix/store/hkwz2096ymg1ykj9ia0l4kkmyamdyn39-josm-16239	1166060328
```
  * darwin (-358 MB)
```sh
$ nix path-info -S ./result
/nix/store/4b9vylj6h54x6lb2lyxkgjq0xmf5i2hq-josm-16239	  373218592
$ nix path-info -S ./result
/nix/store/fn5r4vyr800vxk112m5wm1247jgfr6n5-josm-16239	   15304816
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87254
base-commit: 73e20c730dd886d5778cd6a0d34b110950d871bd
