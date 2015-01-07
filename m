From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC's terminfo and haskeline library lack reference to ncurses
Date: Wed, 07 Jan 2015 08:19:55 +0000
Message-ID: <5616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5616
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC installs `terminfo` and `haskeline` core libraries. We cannot use these libraries in our builds, however, because they have an undeclared dependency on `ncurses`. Packages that depend on either one of those libraries fail to compile,
```
Loading package terminfo-0.4.0.0 ... <command line>: can't load .so/.DLL for: libncursesw.so (libncursesw.so: cannot open shared object file: No such file or directory)
```
..., because ncurses isn't found at build time. This can be solved by patching the installed terminfo package description to add appropriate `ncurses` paths to the `library-dirs` and `include-dirs` stanzas.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5616
