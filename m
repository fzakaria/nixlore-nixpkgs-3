From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 00:55:35 +0000
Message-ID: <39027.c381795350@nixpkgs.nixlore.dev>
In-Reply-To: <39027@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#issuecomment-381795350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39027&attempt_id=ff15f1b7-4bd0-46d1-9a1f-1fea0631de50)

Attempted: grass

Partial log (click to expand)
```
       ^~~~~
/build/hdf-4.2.13/hdf/src/hdatainfo.h:53:32: error: unknown type name 'int32'; did you mean 'int'?
   (int32 vgid, intn attrindex, int32 *offset, int32 *length);
                                ^~~~~
                                int
building of '/nix/store/i5jnsjnjf02gn92g3k89z9khb58wg2s4-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/bj7rrq4w4sdb2as9gc6wcnr60050ds9d-gdal-2.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x71ddji531i33kjlc197qr1wbsajnlzq-libLAS-1.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1bkd824q4kn48g6rlx651avsq50v6g9h-grass-7.2.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1bkd824q4kn48g6rlx651avsq50v6g9h-grass-7.2.2.drv' failed
```
