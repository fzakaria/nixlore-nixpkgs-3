From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.8.0 -> 52.9.0 [Critical security fixes]
Date: Wed, 04 Jul 2018 18:15:15 +0000
Message-ID: <43012.c402537622@nixpkgs.nixlore.dev>
In-Reply-To: <43012@nixpkgs.nixlore.dev>
References: <43012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43012#issuecomment-402537622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43012&attempt_id=17095258-58bb-47a3-801d-a98223691fb0)

Attempted: thunderbird

Partial log (click to expand)
```
                                                    ^
/build/objdir/dist/include/mozilla/mozalloc.h:183:34: note: in expansion of macro 'MOZALLOC_THROW_BAD_ALLOC_IF_HAS_EXCEPTIONS'
 #define MOZALLOC_THROW_BAD_ALLOC MOZALLOC_THROW_BAD_ALLOC_IF_HAS_EXCEPTIONS
                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/objdir/dist/include/mozilla/mozalloc.h:204:35: note: in expansion of macro 'MOZALLOC_THROW_BAD_ALLOC'
 void* operator new[](size_t size) MOZALLOC_THROW_BAD_ALLOC
                                   ^~~~~~~~~~~~~~~~~~~~~~~~
make[3]: Entering directory '/build/objdir/image/decoders/icon/gtk'
building of '/nix/store/yns4ra0fyr4wgffy95kpym7017w0zcxd-thunderbird-52.9.0.drv' timed out after 3600 seconds
error: build of '/nix/store/yns4ra0fyr4wgffy95kpym7017w0zcxd-thunderbird-52.9.0.drv' failed
```
