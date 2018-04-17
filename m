From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 19:06:36 +0000
Message-ID: <39027.c382106807@nixpkgs.nixlore.dev>
In-Reply-To: <39027@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#issuecomment-382106807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39027&attempt_id=148361b1-6f3e-4180-96f2-f448bfc209a6)

Attempted: grass

Partial log (click to expand)
```
                  ^~~~~
                  int
/build/hdf-4.2.13/hdf/src/bitvect.h:381:35: error: unknown type name 'int32'; did you mean 'int'?
 HDFLIBAPI int32 bv_find(bv_ptr b, int32 last_find, bv_bool value);
                                   ^~~~~
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mj1k7ibccn1lsqnvd6h01r6wfqvdzjqy-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wlflw1az5lzb049jlbq3x845wa8ch3d6-libLAS-1.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/284hrlmyi5vmw5kjsnyl28gmh7nwz55z-grass-7.2.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/284hrlmyi5vmw5kjsnyl28gmh7nwz55z-grass-7.2.2.drv' failed
```
