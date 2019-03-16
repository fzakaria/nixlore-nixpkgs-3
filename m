From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] homebank: 5.2.2 -> 5.2.3
Date: Sat, 16 Mar 2019 13:59:57 +0000
Message-ID: <57753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57753
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest version. Changes in this release:
 * change: conforming to Windows HIG for button order in dialogs
 * new   : statistics report, added account
 * new   : trend time report, added half year interval
 * new   : added console error message for load/save preference file
 * new   : #1817796 hungarian Categories
 * wish  : #1819356 sortable columns during import
 * wish  : #1817278 fill paymode/category independently from payee
 * wish  : #1816219 enable to import unlimited account
 * wish  : #1814452 reorder split transactions
 * wish  : #1811969 add tags manager
 * wish  : #1796564 "Show all accounts" should not be shown when no account is selected
 * wish  : #1797808 scheduled home list to show remaining occurence
 * wish  : #1791482 OFX import to allow mapping the "name" field to "info"
 * wish  : #1674029 remind expander state into 'Your account' list
 * wish  : #1336928 display list of available tags in txn dialog
 * wish  : #619315  enable tag for trend time report
 * bugfix: tag with empty string was possible
 * bugfix: tag duplicate within a same txn was possible
 * bugfix: month in budget dialog were not translated
 * bugfix: statistics report total for tag was wrong
 * bugfix: trendtime report for category was wrong in filtering
 * bugfix: budget clear was not counting for a change
 * bugfix: #1815964 internal transfer transactions from .ofx files does not import
 * bugfix: #1814213 incorrect budget report when budget set only for subcategory
 * bugfix: #1811962 rapport statistiques : opÃ©ration avec Ã©tiquette absente ; gestion des dates
 * bugfix: #1806183 typo error institition
 * bugfix: #1805250 consistent naming for 'range'
 * bugfix: #1796564 "show all accounts" should not be shown when no account is selected
 * bugfix: #1720185 win/GTK: copy/paste text only work once with key shortcut

(http://homebank.free.fr/ChangeLog)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57753
base-commit: 59c5630f605255e7c514062993c29abe4c328a4b
