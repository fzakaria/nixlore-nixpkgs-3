From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dropbox can't start due to missing libGL.so.1
Date: Sat, 12 Mar 2016 12:03:19 +0000
Message-ID: <13859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13859
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
```
Linux meep 4.4.3-300.fc23.x86_64 #1 SMP Fri Feb 26 18:45:40 UTC 2016 x86_64 x86_64 x86_64 GNU/Linux
```
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
LSB Version:    :core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID: Fedora
Description:    Fedora release 23 (Twenty Three)
Release:    23
Codename:   TwentyThree
```
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.10
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09pre78567.370c318"
## Describe your issue here

When I run `dropbox` (at `/nix/store/c8s3jycdcgvdwcxnnc2w5fdhhrbm7304-dropbox-3.14.7/bin/dropbox`), I get:
```
Couldn't start Dropbox.
This is usually because of a permissions error. Storing your home folder on a network share can also cause an error.

Get more help at https://www.dropbox.com/c/help/permissions_error

Please contact Dropbox support with the following info for help:

/tmp/dropbox_errorSUnHYs.txt
```
Checking that log file, it ends with:
```
(...)
Traceback (most recent call last):
  File "dropbox/client/main.py", line 4698, in main_startup
  File "dropbox/client/main.py", line 2043, in run
  File "ui/common/uikit.py", line 401, in create_ui_kit
  File "dropbox/client/ui/qt/__init__.py", line 28, in <module>
  File "PyQt5/QtWidgets.py", line 14, in <module>
ImportError: libGL.so.1: cannot open shared object file: No such file or directory
```
This looks exactly like #11728, even though that's been fixed for some time. Looks like @bendlas and @ttuegel fixed this last time - any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13859
