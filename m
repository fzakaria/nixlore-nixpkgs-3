From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrong merging of kernel "optional" setting
Date: Wed, 23 Oct 2019 11:25:53 +0000
Message-ID: <71803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71803
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `optional` character of a kernel configuration is set to true upon merging instead of false.

The fix is to update kernel_config.nix to:
```
  mergeFalseByDefault = locs: defs:
    if defs == [] then abort "This case should never happen."
    else if any (x: x.value == false) defs then false
    else true;
```
I need to update/check the tests too

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71803
