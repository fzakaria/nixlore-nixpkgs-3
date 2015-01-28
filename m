From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: better support for customization of CXXFLAGS and debugging
Date: Wed, 28 Jan 2015 19:42:27 +0000
Message-ID: <6033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6033
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently NixOS builds all packages without debug symbols. I do some development in NixOS and it is very inconvenient that gdb can not even show backtraces right. Currently I do some hacks to specify NIX_CFLAGS_COMPILE/NIX_LDFLAGS on per package basis.

Other distributions strips debug symbols into separate packages (-dbg) that can be installed separately. It would be great if NixOS had a parameter of a package whether to build with debug symbols or not.

Probably it would be even better if it is allowed to override in NixOS specific compiler flags. Here is a list of options I think are useful to override:

```
-g/-g0 -- for debug symbols
-Og -- for better debugging
-fno-omit-frame-pointer -- for tools that don't support dwarf
-fsanitize=address/-fsanitize=memory/... -- for debugging
```

Also I think it would be useful to have a option that puts source files that are referenced in debug info into /nix/store, so user is able to step in debugger a code of libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6033
