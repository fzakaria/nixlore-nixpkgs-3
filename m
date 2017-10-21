From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: init at 0.1.1
Date: Sat, 21 Oct 2017 20:14:06 +0000
Message-ID: <30598.c338429283@nixpkgs.nixlore.dev>
In-Reply-To: <30598@nixpkgs.nixlore.dev>
References: <30598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30598#issuecomment-338429283
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the macos build log:
```
In file included from /tmp/nix-build-zig-0.1.1.drv-0/zig-0.1.1-src/deps/lld/COFF/Config.h:13:
In file included from /nix/store/pqwvpnqhskx1h1mkwcbf3713rdnzgg7f-llvm-5.0.0/include/llvm/ADT/StringRef.h:13:
/nix/store/pqwvpnqhskx1h1mkwcbf3713rdnzgg7f-llvm-5.0.0/include/llvm/ADT/STLExtras.h:20:10: fatal error: 'algorithm' file not found
#include <algorithm> // for std::all_of
 ^~~~~~~~~~~
```
Do we need to manually pass in libstdc++ or something? (the other platforms built successfully)
