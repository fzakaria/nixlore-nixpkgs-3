From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 20:48:07 +0000
Message-ID: <59241.c481859381@nixpkgs.nixlore.dev>
In-Reply-To: <59241@nixpkgs.nixlore.dev>
References: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241#issuecomment-481859381
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `darwin.apple_sdk` derivation the path is `/nix/store/hwzi8c5fcvrkcq6h9hinlfn0b43lzimd-MacOS_SDK-10.10-dev/include/xpc/xpc.h`. As long as `/nix/store/hwzi8c5fcvrkcq6h9hinlfn0b43lzimd-MacOS_SDK-10.10-dev/include` is being set as an include path for `clang` then the `#include <xpc/xpc.h>` should work.
