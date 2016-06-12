From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkDerivation without an "out" output not possible
Date: Sun, 12 Jun 2016 17:54:09 +0000
Message-ID: <16182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16182
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears nixpkgs makes it impossible to have no "out" output:
```
nix-build -E 'with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; outputs = [ "foo" ]; }'
these derivations will be built:
  /nix/store/23xfwynwyrqa8xnijf7faqhbq1x2laq5-test.drv
building path(s) ‘/nix/store/yjnv7jx3d7x832dxcx5lvdrqs9xd0ryb-test-foo’
Error: _assignFirst found no valid variant!
builder for ‘/nix/store/23xfwynwyrqa8xnijf7faqhbq1x2laq5-test.drv’ failed with exit code 1
```
cc @vcunat, based on the git blame of `_assignFirst`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16182
