From: "nekoniaow" <nekoniaow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 15 Nov 2022 02:37:16 +0000
Message-ID: <79303.c1314680813@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1314680813
X-GitHub-Login: nekoniaow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: https://github.com/chaincodelabs/libmultiprocess/issues/75#issuecomment-1262334271
> The issue is that util.cpp depends on capnp headers, but the current build doesn't explicitly add the capnp include directory. On my system, the bug was hidden because I'm using a nix environment, and just adding the capnproto dependency to it seems to automatically set CMAKE_INCLUDE_PATH and NIX_CFLAGS_COMPILE to include the capnp include directory. But if I manually override these I see the same error you reported, and the fix above is necessary.

In light of this example I fail to see how the use of `NIX_CFLAGS_COMPILE` is not a problem since it can hide the fact that our own build setup is incorrectly specified.

Using it locally to solve temporary problems is completely understandable but those changes, once submitted, compromise the environment of depending packages which seems to go against the Nix philosophy.
