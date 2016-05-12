From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Thu, 12 May 2016 17:08:08 +0000
Message-ID: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, if I import modules (I'm using the module system for something other than NixOS) that are not top-level files, errors will be reported similarly to:
```
 The option `foo' defined in `<unknown-file>' does not exist.
```
I think `<unknown-file>` could be improved by using `unsafeGetAttrPos` to try a bit harder to figure out where the module is defined. It obviously still won't work in all cases, but it will probably work in more cases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15417
