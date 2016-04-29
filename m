From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notify-osd no longer builds
Date: Fri, 29 Apr 2016 05:33:54 +0000
Message-ID: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Compilation of `notify-osd` fails because it can't find `dbus-binding-tool`.
```
Making all in src
make[2]: Entering directory '/tmp/nix-build-notify-osd-0.9.34.drv-0/notify-osd-0.9.34/src'
/nix/store/d20f169ryps7ds2qak0r5n1f4hhxr80h-bash-4.3-p42/bin/bash ../libtool --mode=execute /nix/store/hxsbjbjn7g1j1cf60n228yi9wnzrl4yk-dbus-glib-0.104/bin/dbus-binding-tool --prefix=stack --mode=glib-server --output=stack-glue.h notify-osd.xml
../libtool: line 10051: /nix/store/hxsbjbjn7g1j1cf60n228yi9wnzrl4yk-dbus-glib-0.104/bin/dbus-binding-tool: No such file or directory
Makefile:1109: recipe for target 'stack-glue.h' failed
make[2]: *** [stack-glue.h] Error 127
make[2]: Leaving directory '/tmp/nix-build-notify-osd-0.9.34.drv-0/notify-osd-0.9.34/src'
Makefile:330: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-notify-osd-0.9.34.drv-0/notify-osd-0.9.34'
Makefile:261: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/i03p6rzqg8vjvkdkncawvzf8p6bllv8m-notify-osd-0.9.34.drv’ failed with exit code 2
```
### Steps to reproduce

`nix-env -i notify-osd`
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre82105.7465bcd (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15074
