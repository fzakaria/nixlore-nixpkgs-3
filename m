From: "jamessan" <jamessan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 18:51:43 +0000
Message-ID: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223
X-GitHub-Login: jamessan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When dynamically linking to jemalloc on OSX, neovim can encounter this jemalloc bug --
 https://github.com/jemalloc/jemalloc/issues/895.  Static linking somehow avoids that jemalloc bug, thus preventing people from running into issues like https://github.com/neovim/neovim/issues/5681 and https://github.com/neovim/neovim/issues/6972.

We're changing neovim to [prefer static linkage for jemalloc on OSX](https://github.com/neovim/neovim/pull/6979), but that won't be released soon.  It may be worthwhile to change the NixOS package to static link.

Also, there was some concern that the upstream change could break the part of the package build that [changes the path to the dynamic library](https://github.com/NixOS/nixpkgs/blob/3abfc161f947fd3487a2ff65a0fdf24415df3505/pkgs/applications/editors/neovim/default.nix#L132-L136).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27223
