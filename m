From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] signal-desktop: 1.29.6 -> 1.30.0
Date: Fri, 24 Jan 2020 13:47:10 +0000
Message-ID: <78413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78413
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/signalapp/Signal-Desktop/releases/tag/v1.30.0

#### Current problem

This currently fails with the following error message:
```bash
/run/current-system/sw/bin/signal-desktop: symbol lookup error: /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpangoft2-1.0.so.0: undefined symbol: pango_font_get_hb_font
```
The problem seems to be that signal-desktop is looking in the wrong place as this symbol is defined in `libpango-1.0.so`:
```bash
$ nm -D /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpangoft2-1.0.so.0 | grep pango_font_get_hb_font
                 U pango_font_get_hb_font
$ nm -D /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpango-1.0.so | grep pango_font_get_hb_font
0000000000018220 T pango_font_get_hb_font
```
But the new `autoPatchelfHook` abstraction (https://github.com/NixOS/nixpkgs/pull/77850) seems to select the wrong shared library (a bundled one instead of the system library):
```bash
$ ldd /nix/store/jjlnp1yid3bcj8yyj0jlr2ykpy30ivnq-signal-desktop-1.30.0/bin/.signal-desktop-wrapped | grep pango
	libpangocairo-1.0.so.0 => /nix/store/jjlnp1yid3bcj8yyj0jlr2ykpy30ivnq-signal-desktop-1.30.0/lib/Signal/resources/app.asar.unpacked/node_modules/sharp/vendor/lib/libpangocairo-1.0.so.0 (0x00007f8e88264000)
	libpango-1.0.so.0 => /nix/store/jjlnp1yid3bcj8yyj0jlr2ykpy30ivnq-signal-desktop-1.30.0/lib/Signal/resources/app.asar.unpacked/node_modules/sharp/vendor/lib/libpango-1.0.so.0 (0x00007f8e88014000)
	libpangoft2-1.0.so.0 => /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpangoft2-1.0.so.0 (0x00007f8e864bc000)
```
Which doesn't contain the required symbol ([added in version 1.44](https://developer.gnome.org/pango/stable/api-index-1-44.html)):
```bash
$ nm -D /nix/store/jjlnp1yid3bcj8yyj0jlr2ykpy30ivnq-signal-desktop-1.30.0/lib/Signal/resources/app.asar.unpacked/node_modules/sharp/vendor/lib/libpango-1.0.so.0 | grep pango_font_get_hb_font || echo "No match"
No match
```
@worldofpeace: Any ideas what to do here? I guess we could e.g. manually change the search path, but maybe there's a better solution for such cases.

**Update (also relevant):** `Signal/resources/app.asar.unpacked/node_modules/sharp` is new in version 1.30.0: https://github.com/signalapp/Signal-Desktop/issues/3919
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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78413
base-commit: 62d86db572901a960838d4d5acadc039b207cfef
