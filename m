From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autojump fails "undefined symbol: _PyCodecInfo_GetIncrementalEncoder"
Date: Thu, 07 Jul 2016 23:13:45 +0000
Message-ID: <16790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16790
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Autojump fails with an undefined symbol error.
### Steps to reproduce
```
% git log -p | grep commit | head -n 1
commit a2ebf45b4708d6103c77734e04d9067e57ea5cd5

% cat bisect.sh 
#!/usr/bin/env bash

set -ex

export NIXPKGS=${NIXPKGS:-$HOME/packages/nixpkgs}
nix-env --file "$NIXPKGS" -iA autojump
autojump --help

% ./bisect.sh 
+ export NIXPKGS=/home/jchee/packages/nixpkgs
+ NIXPKGS=/home/jchee/packages/nixpkgs
+ nix-env --file /home/jchee/packages/nixpkgs -iA autojump
replacing old ‘autojump-22.2.4’
installing ‘autojump-22.2.4’
+ autojump --help
Traceback (most recent call last):
  File "/home/jchee/.nix-profile/bin/autojump", line 43, in <module>
    from autojump_data import dictify
  File "/nix/store/dr4sm5yc6wxddbdwvy59439p51fqyb4g-autojump-22.2.4/bin/autojump_data.py", line 10, in <module>
    from tempfile import NamedTemporaryFile
  File "/nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/tempfile.py", line 32, in <module>
    import io as _io
  File "/nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/io.py", line 51, in <module>
    import _io
ImportError: /nix/store/crvgrgvya6ggj67qknbs6aq7lp03n9v1-python-2.7.11/lib/python2.7/lib-dynload/_io.so: undefined symbol: _PyCodecInfo_GetIncrementalEncoder
```
## Technical details
- System: % lsb_release -a
  LSB Version:    :base-4.0-amd64:base-4.0-noarch:core-4.0-amd64:core-4.0-noarch:graphics-4.0-amd64:graphics-4.0-noarch:printing-4.0-amd64:printing-4.0-noarch
  Distributor ID: CentOS
  Description:    CentOS release 6.6 (Final)
  Release:        6.6
  Codename:       Final
- Nix version: % nix-env --version
  nix-env (Nix) 1.11.2
- Nixpkgs version: % nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
  "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16790
