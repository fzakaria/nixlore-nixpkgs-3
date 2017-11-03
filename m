From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell command example in python docs is wrong
Date: Fri, 03 Nov 2017 15:30:21 +0000
Message-ID: <31196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31196
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following example in the python docs does not work since `-i` on the second line is supposed to be the interpreter and `-p` is for the packages:

```
#! /usr/bin/env nix-shell
#! nix-shell -i 'python3.withPackages(ps: [ps.numpy])'

import numpy

print(numpy.__version__)
```

The fix is simply:

```
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p 'python3.withPackages(ps: [ps.numpy])'

import numpy

print(numpy.__version__)
```

### Steps to reproduce



## Technical details

* System: 18.03pre118631.66b63d2f5a
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118631.66b63d2f5a
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31196
