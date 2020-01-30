From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gambit should use the gcc it was compiled with
Date: Thu, 30 Jan 2020 21:48:04 +0000
Message-ID: <78921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78921
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying gerbil on macOS as installed with nix, it correctly invoked the gambit from nix that it was compiled with, but gambit itself invoked the gcc from the PATH, which was clang, with humorous results. Instead, gambit should somehow be made to use the gcc from nix that it was compiled in, at least by default.


### Steps to reproduce

The following steps will reproduce the bug in an obvious way on a mac where `gcc` by default is actually a link to `clang`. But the bug is latent on any installation where the `gcc` in the PATH is not fully compatible with the one used to compile gambit:
```
nix-env -iA nixpkgs.gerbil-unstable
gxpkg install github.com/fare/gerbil-utils
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78921
