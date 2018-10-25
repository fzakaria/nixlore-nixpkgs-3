From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 07:35:21 +0000
Message-ID: <48927.c432945989@nixpkgs.nixlore.dev>
In-Reply-To: <48927@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#issuecomment-432945989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48927&attempt_id=35b78a9d-caba-407d-8a55-9b8c5165134a)

Attempted: signify

Partial log (click to expand)
```
sha2.c:952:1: error: only weak aliases are supported on darwin
MAKE_CLONE(SHA512_256Pad, SHA512Pad);
^
./compat.h:30:20: note: expanded from macro 'MAKE_CLONE'
                                __attribute__((alias (#src)))
                                               ^
16 errors generated.
make: *** [<builtin>: sha2.o] Error 1
builder for '/nix/store/6bbfj7c6h65x6l3wnrp90wwc7caqxk17-signify-24.drv' failed with exit code 2
error: build of '/nix/store/6bbfj7c6h65x6l3wnrp90wwc7caqxk17-signify-24.drv' failed
```
