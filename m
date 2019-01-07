From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups.x86_64-darwin fails on master
Date: Mon, 07 Jan 2019 23:27:48 +0000
Message-ID: <53609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53609
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cups is failing on master:

https://hydra.nixos.org/build/86794974
```
In file included from adminutil.c:20:
In file included from ./cups-private.h:24:
In file included from ./debug-private.h:24:
../cups/versioning.h:46:14: fatal error: 'os/availability.h' file not found
#    include <os/availability.h>
             ^~~~~~~~~~~~~~~~~~~
1 error generated.
```
I can't figure out why this is happening. Maybe someone can do a bisect?

https://hydra.nixos.org/job/nixpkgs/trunk/cups.x86_64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53609
