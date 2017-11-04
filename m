From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Sat, 04 Nov 2017 12:27:12 +0000
Message-ID: <31228.c341893054@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-341893054
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is probably no upstreamable fix other than implementing a flag like `-DCMAKE_SKIP_BUILD_RPATH`. Even if you were to reimplement resizing logic they would not accept it as they believe they are doing the right thing: https://github.com/mesonbuild/meson/issues/314#issuecomment-340015756

Or perhaps they will upstream resizing logic (to handle the case when `install_rpath` is longer than `old_rpath`), but not the part that appends `old_rpath` to `new_rpath`.

By the way, see: [pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52](https://github.com/nixos/nixpkgs/blob/48a4d6d7e7cd780b5678a030f0a383becb249b20/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L52)

This should have the same effect as skipping rpath fixup entirely (which is what we currently do with Meson). How come CMake builds that have internal libraries aren't affected?
