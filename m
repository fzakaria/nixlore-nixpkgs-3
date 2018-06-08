From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'gi.repository.Gst' object has no attribute '_overrides_module'
Date: Fri, 08 Jun 2018 15:56:19 +0000
Message-ID: <41711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41711
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Gstreamer gintrospection overrides are not taken into consideration. 

### Steps to reproduce

```py
#!/usr/bin/env nix-shell
#!nix-shell -p "python3.withPackages (pp: [pp.ipython pp.gst-python pp.pygobject3])" -p gobjectIntrospection -p gst_all_1.gstreamer -p gst_all_1.gst-plugins-base -i python
#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/164b580b361bccd9ee2df8e7f610814db1af8e49.tar.gz

import gi
gi.require_version("Gst", "1.0")
from gi.repository import Gst

try:
    getattr(Gst, "_overrides_module")
except AttributeError:
    print("Python gst overrides not installed! Try 'apt install python-gst-1.0' or 'apt install python3-gst-1.0'")

# Throws `TypeError: object() takes no parameters`
Gst.Fraction(15, 1)
```

Also fail with `python27`. Not a new problem as could also be repoduce using nixpkgs `017561209e933f3de086e04211dc48cf37d1ee82`.

## Technical details

```bash
$ nix-shell -p nix-info --run "nix-info -m" - system: `"x86_64-linux"`
 - host os: `Linux 4.14.37, NixOS, 18.03.git.ce0d9d6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - nixpkgs: `/home/rgauthier/.nix-defexpr/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41711
