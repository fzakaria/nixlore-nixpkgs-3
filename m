From: "hotpxl" <hotpxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC and Clang include paths missing
Date: Thu, 13 Aug 2015 08:38:37 +0000
Message-ID: <9230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9230
X-GitHub-Login: hotpxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, GCC and Clang have some paths for finding include files. I could print out the location by
```
g++ -v -E -x c++ - < /dev/null
```
For Debian system G++, it has `/usr/include` and `/usr/local/include` in its search path. So I expect Nix-built G++ to include `<NIX_PROFILE>/include`. But it doesn't. So every time I installed a new library using Nix, and I want to use it in development, I still need to add `<NIX_PROFILE>/include` manually to headers search paths. I wonder if it's a bug or a Nix philosophy?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9230
