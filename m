From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxml header files location problem
Date: Mon, 28 Dec 2015 01:31:14 +0000
Message-ID: <11993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11993
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos: 16.03pre73316.93d8671

when I install lxml with
```
nix-env -iA nixos.libxml2
```
the header files are in `../include/libxml2/libxml/*h`. Most apps require <libxml/*.h> headers and this additional subdirectory makes some problems.

I solved that by adding that path to C_INCLUDE_PATH, but probably better solution would be to remove this one level of directory, what do you think?

(my particular use case is to install lxml with virtualenv/pip)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11993
