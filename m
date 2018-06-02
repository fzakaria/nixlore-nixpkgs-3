From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: add nss to allow for building pdfsig
Date: Sat, 02 Jun 2018 12:02:32 +0000
Message-ID: <30037.c394082278@nixpkgs.nixlore.dev>
In-Reply-To: <30037@nixpkgs.nixlore.dev>
References: <30037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30037#issuecomment-394082278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30037&attempt_id=48372b31-2d08-4640-a4ed-2db6dd3fd016)

Attempted: poppler_utils

Partial log (click to expand)
```
../utils/pdfsig.cc:107:63: error: use of undeclared identifier 'basename'
    GooString *path = GooString::format(format->getCString(), basename(filename), sig_num);
                                                              ^
1 error generated.
[160/219] Linking CXX executable utils/pdffonts
[161/219] Building CXX object utils/CMakeFiles/pdfdetach.dir/parseargs.cc.o
[162/219] Building CXX object utils/CMakeFiles/pdfunite.dir/pdfunite.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/l2yly51v9sy53ncmfi33x7ix4zrm01n6-poppler-utils-0.65.0.drv' failed with exit code 1
error: build of '/nix/store/l2yly51v9sy53ncmfi33x7ix4zrm01n6-poppler-utils-0.65.0.drv' failed
```
