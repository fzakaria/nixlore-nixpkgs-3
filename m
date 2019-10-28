From: "azuzunaga" <azuzunaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.23.2 -> 0.24.0
Date: Mon, 28 Oct 2019 23:33:54 +0000
Message-ID: <72155.c547191123@nixpkgs.nixlore.dev>
In-Reply-To: <72155@nixpkgs.nixlore.dev>
References: <72155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72155#issuecomment-547191123
X-GitHub-Login: azuzunaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on macOS. I did the following:

- [x] `nix-build -A crawl`
- [x] `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of binary file
  ```
  $ ./result/bin/crawl --version
  Crawl version 0.24.0
  Save file version 34.211
  Compiled with GCC 4.2.1 Compatible Clang 7.1.0 (tags/RELEASE_710/final)
  Build platform: x86_64-apple-darwin19.0.0
  Platform: x86_64-apple-darwin19.0.0
  CFLAGS: -O2 -pipe -Wall -Wformat-security -Wundef -Wno-array-bounds -Wno-format-zero-length -Wmissing-declarations -Wredundant-decls -Wno-tautological-unsigned-enum-zero-compare -Wno-parentheses -Wwrite-strings -Wshadow -pedantic -Wuninitialized -Iutil -I. -isystem /nix/store/0jywmrg1liyj2a3dd0wr8m529dqnxbxd-lua-5.1.5/include -Irltiles -DWIZARD -DASSERTS -DCLUA_BINDINGS -DSAVE_DIR_PATH="~/.crawl" -DDATA_DIR_PATH="/nix/store/qy8p1llzr77sgsdw36l9ypia7p9xsfya-crawl-0.24.0/" -D_DARWIN_C_SOURCE -isystem /nix/store/kn9vmxkfpa69w3j9rkm12zr728ix2s2g-ncurses-6.1-20190112-dev/include
  LDFLAGS: -rdynamic -O2
  ```
