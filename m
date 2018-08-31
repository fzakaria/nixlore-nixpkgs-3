From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.15.0 -> 1.16.0
Date: Fri, 31 Aug 2018 09:33:22 +0000
Message-ID: <45795.c417609585@nixpkgs.nixlore.dev>
In-Reply-To: <45795@nixpkgs.nixlore.dev>
References: <45795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45795#issuecomment-417609585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45795&attempt_id=dd564e90-e2b1-4cef-8344-da4ff6122a8e)

Attempted: weston, sway

Partial log (click to expand)
```
  messageCtx = (wtsChannelMessage*) (UINT_PTR) message.context;
                                    ^
/build/FreeRDP-1.2.0-beta1-android9/libfreerdp/core/server.c:1051:15: warning: cast to pointer from integer of different size [-Wint-to-pointer-cast]
  messageCtx = (wtsChannelMessage*) (UINT_PTR) message.context;
               ^
make[1]: *** [CMakeFiles/Makefile2:1072: libfreerdp/CMakeFiles/freerdp.dir/all] Error 2
make: *** [Makefile:134: all] Error 2
builder for '/nix/store/6snkxai0m44c2n12qdx64vj5cicxlshj-freerdp-1.2.0-beta1+android9.drv' failed with exit code 2
cannot build derivation '/nix/store/8dbn2hc9fc997g5v93g72fkqrxnxmi75-weston-4.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8dbn2hc9fc997g5v93g72fkqrxnxmi75-weston-4.0.0.drv' failed
```
