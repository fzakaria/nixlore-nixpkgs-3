From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stress-ng: fails to build on missing strlcat
Date: Wed, 30 Oct 2019 11:04:43 +0000
Message-ID: <72292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72292
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
stress-ng fails to build with
`stress-str.c:605:33: error: 'strlcat' undeclared here (not in a function);`. This looks like a missing libbsd include, but I don't know why it would miss it. Removing the libbsd dependency allows it to build without the strlcat stress test.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A stress-ng`

**Expected behavior**
Package builds

**Metadata**
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: stress-ng
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72292
