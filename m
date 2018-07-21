From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: Fix non-executable items and Python bindings
Date: Sat, 21 Jul 2018 07:07:28 +0000
Message-ID: <43859.c406776325@nixpkgs.nixlore.dev>
In-Reply-To: <43859@nixpkgs.nixlore.dev>
References: <43859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43859#issuecomment-406776325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43859&attempt_id=71f964ca-d441-4605-b29c-78e885fc902e)

Attempted: appleseed, python.pkgs.appleseed

Partial log (click to expand)
```
                 from ../../WebCore/generated/JSSVGMaskElement.h:26,
                 from ../../WebCore/generated/JSSVGMaskElement.cpp:25:
../../JavaScriptCore/wtf/NullPtr.h:48:1: warning: identifier 'nullptr' is a keyword in C++11 [-Wc++11-compat]
 extern std::nullptr_t nullptr;
 ^~~~~~
building of '/nix/store/1zzsswwwv4wpkdw297garimd7rm80dvh-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/rnsl83vg3x7aaiq63jryizqb4pzy2p20-python2.7-PyQt-x11-gpl-4.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9idgw05kxriqcmkpc496h7bw45pxjk58-seexpr-2.11.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/icipn6vybrd5l4c17x3qswnisfgn0cr0-appleseed-1.9.0-beta.drv': 5 dependencies couldn't be built
error: build of '/nix/store/icipn6vybrd5l4c17x3qswnisfgn0cr0-appleseed-1.9.0-beta.drv' failed
```
