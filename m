From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsboat: fix on darwin
Date: Thu, 14 May 2020 19:10:57 +0000
Message-ID: <87838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87838
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changelog:
1. Move libiconv from nativeBuildInputs to buildInputs, fixes:
```
./libxml/encoding.h:29:10: fatal error: 'iconv.h' file not found
#include <iconv.h>
         ^~~~~~~~~
1 error generated.
```
2. Add ncurses to nativeBuildInputs, fixes:
```
Checking for package ncurses using ncurses-config... not found

You need package ncurses in order to compile this program.
Please make sure it is installed.
./config.sh: line 87: curl-config: command not found
./config.sh: line 91: curl-config: command not found
```
3. Add gettext to buildInputs, fixes:
```
In file included from src/configcontainer.cpp:10:
./config.h:15:10: fatal error: 'libintl.h' file not found
#include <libintl.h>
         ^~~~~~~~~~~
1 error generated.
```
4. Fix prefix, otherwise newsboat searches for translations in /usr/local/share

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @dywedir @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87838
base-commit: 32d58830da12c91549c826bbd69071b743083677
