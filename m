From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gpsbabel: fix darwin build
Date: Mon, 06 Mar 2017 22:32:35 +0000
Message-ID: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To hopefully fix [build on Darwin](https://hydra.nixos.org/build/49778334):
```
clang  -g -O2 -Wall -c   -I. -F/nix/store/v8lv37s2yi2sz6h2w8nbcim9mdd2g0fn-qt-4.8.7/lib  -DHAVE_CONFIG_H -DNEW_STRINGS mac/libusb/darwin.c -o mac/libusb/darwin.o
mac/libusb/darwin.c:62:10: fatal error: 'IOKit/IOCFBundle.h' file not found
#include <IOKit/IOCFBundle.h>
```
Note, I have no means to build on OSX so cannot say whether this PR actually fixes the issue.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23572
base-commit: 7813c9676a42f12d1aedbb73070aa2500072ad0c
