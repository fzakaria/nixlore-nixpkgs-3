From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: nix-shell with buildEnv is broken
Date: Fri, 27 Nov 2015 08:49:24 +0000
Message-ID: <11303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11303
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing `nix-shell` with a `shell.nix` containing
```
with import <nixpkgs> {};

( pkgs.python35.buildEnv.override  {
  extraLibs = with pkgs.python35Packages; [ numpy toolz ];
}).env
```
will give you the interpreter, but not the extra libs `numpy` and `toolz`.
@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11303
