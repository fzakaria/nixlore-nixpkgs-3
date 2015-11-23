From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do functors work?
Date: Mon, 23 Nov 2015 19:49:53 +0000
Message-ID: <11233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11233
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...because maybe I'm not understanding the way they are intended in the nix manual:
```
with import <nixpkgs> {};

{ __functor = self: runCommand "foo" {} ''
  echo foo > $out
  '';
}
```
```
$ nix-build functor.nix
$
```
No result. Removing the `self` argument to the functor instead produces the derivation.

cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11233
