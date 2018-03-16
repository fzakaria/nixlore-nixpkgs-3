From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tor browsers
Date: Fri, 16 Mar 2018 18:31:00 +0000
Message-ID: <37158.c373805291@nixpkgs.nixlore.dev>
In-Reply-To: <37158@nixpkgs.nixlore.dev>
References: <37158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37158#issuecomment-373805291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37158&attempt_id=a1c4a8d9-f196-4887-8f31-59825bd7341d)

Attempted: firefoxPackages.tor-browser

Partial log (click to expand)
```
 #define MOZALLOC_THROW_BAD_ALLOC_IF_HAS_EXCEPTIONS throw(std::bad_alloc)
                                                    ^
/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/mozilla/mozalloc.h:183:34: note: in expansion of macro 'MOZALLOC_THROW_BAD_ALLOC_IF_HAS_EXCEPTIONS'
 #define MOZALLOC_THROW_BAD_ALLOC MOZALLOC_THROW_BAD_ALLOC_IF_HAS_EXCEPTIONS
                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/tor-browser/obj-x86_64-pc-linux-gnu/dist/include/mozilla/mozalloc.h:204:35: note: in expansion of macro 'MOZALLOC_THROW_BAD_ALLOC'
 void* operator new[](size_t size) MOZALLOC_THROW_BAD_ALLOC
                                   ^~~~~~~~~~~~~~~~~~~~~~~~
building of '/nix/store/vsni69dd57s22m9hawr33kg620g14c10-tor-browser-unwrapped-7.5.2.drv' timed out after 3600 seconds
error: build of '/nix/store/vsni69dd57s22m9hawr33kg620g14c10-tor-browser-unwrapped-7.5.2.drv' failed
```
