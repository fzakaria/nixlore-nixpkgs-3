From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dpdk is broken
Date: Mon, 09 Mar 2020 14:59:44 +0000
Message-ID: <82153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82153
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
dpdk is broken. See https://hydra.nixos.org/build/113204965 .

**To Reproduce**

`nix-build -A dpdk`

**Expected behavior**

Build runs fine.

**Additional context**

I tried to blindly update to 20.02, per http://core.dpdk.org/download/ and that failed with:
```
Message: lib/librte_telemetry: Defining dependency "telemetry"

drivers/meson.build:20:0: ERROR: Could not execute command "/build/dpdk-20.02/buildtools/list-dir-globs.py ".

A full log can be found at /build/dpdk-20.02/build/meson-logs/meson-log.txt
```
That log file contains at the end:
```
Running command: /build/dpdk-20.02/buildtools/list-dir-globs.py

drivers/meson.build:20:0: ERROR: Could not execute command "/build/dpdk-20.02/buildtools/list-dir-globs.py ".
```
Which doesn't seem interesting to me.. `list-dir-globs.py` contains:
```
#! /usr/bin/env python3
# SPDX-License-Identifier: BSD-3-Clause
# Copyright(c) 2020 Intel Corporation

import sys
import os
from glob import iglob

if len(sys.argv) != 2:
    print("Usage: {0} <path-glob>[,<path-glob>[,...]]".format(sys.argv[0]))
    sys.exit(1)

root = os.path.join(os.getenv('MESON_SOURCE_ROOT', '.'),
                    os.getenv('MESON_SUBDIR', '.'))

for path in sys.argv[1].split(','):
    for p in iglob(os.path.join(root, path)):
        if os.path.isdir(p):
            print(os.path.relpath(p))
```
Maintainer information:

cc @domenkozar @magenbluten @orivej .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82153
