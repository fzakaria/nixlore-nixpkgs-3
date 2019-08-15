From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.typing-extensions fails to build
Date: Thu, 15 Aug 2019 04:04:17 +0000
Message-ID: <66660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66660
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
❯ nix build nixpkgs.pythonPackages.typing-extensions
builder for '/nix/store/v3syy9pmjjylh0bmqhzlsh55gidnv87c-python2.7-typing_extensions-3.7.4.drv' failed with exit code 1; last 10 log lines:
  adding 'typing_extensions-3.7.4.dist-info/top_level.txt'
  adding 'typing_extensions-3.7.4.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  installing
  /build/typing_extensions-3.7.4/dist /build/typing_extensions-3.7.4
  DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7.
  Processing ./typing_extensions-3.7.4-py2-none-any.whl
  Collecting typing>=3.7.4 (from typing-extensions==3.7.4)
    ERROR: Could not find a version that satisfies the requirement typing>=3.7.4 (from typing-extensions==3.7.4) (from versions: none)
  ERROR: No matching distribution found for typing>=3.7.4 (from typing-extensions==3.7.4)
[0 built (1 failed)]
error: build of '/nix/store/v3syy9pmjjylh0bmqhzlsh55gidnv87c-python2.7-typing_extensions-3.7.4.drv' failed
```

```
nix-repl> lib.version
"19.09pre188239.c0e56afddbc"
```
**To Reproduce**
Steps to reproduce the behavior:
1. Get the latest nixpkgs-unstable channel
2. Try to build pythonPackages.typing-extensions

**Expected behavior**
typing-extensions should build without error.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.0-2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(swim): `"nixpkgs-19.09pre188239.c0e56afddbc"`
 - nixpkgs: `/home/swim/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66660
