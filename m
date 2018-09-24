From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: limit concurrent jobs to the maximum supported number
Date: Mon, 24 Sep 2018 16:03:48 +0000
Message-ID: <47255.c424029632@nixpkgs.nixlore.dev>
In-Reply-To: <47255@nixpkgs.nixlore.dev>
References: <47255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47255#issuecomment-424029632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47255&attempt_id=c7a0b4fe-4d6f-46c7-82ee-205d92d522e4)

Attempted: boost155, boost164, boost167

Partial log (click to expand)
```
common.copy stage/lib/libboost_program_options.so.1.55.0
ln-UNIX stage/lib/libboost_program_options.so
...failed updating 3 targets...
...skipped 6 targets...
...updated 556 targets...
builder for '/nix/store/jbi31dss11irrbm3aln9q8q4dnwb8ha5-boost-1.55.0.drv' failed with exit code 1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/djk3jcaya81wgcj8mizfskxn57a853h6-boost-1.64.0-dev
checking for references to /build in /nix/store/djk3jcaya81wgcj8mizfskxn57a853h6-boost-1.64.0-dev...
error: build of '/nix/store/jbi31dss11irrbm3aln9q8q4dnwb8ha5-boost-1.55.0.drv' failed
```
