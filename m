From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa no longer builds libOSMesa.so
Date: Sat, 16 Nov 2013 17:23:01 +0000
Message-ID: <1228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1228
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wine's configure complains <http://hydra.nixos.org/build/6606361/log/raw> about not being able to find libOSMesa:
```
checking for -lOSMesa... not found
...
configure: libOSMesa development files not found (or too old), OpenGL rendering in bitmaps won't be supported.
```
This used to be built as part of Mesa, but now Mesa's configure script <http://hydra.nixos.org/build/6627946/log/raw> says:
```
OSMesa:          no
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1228
