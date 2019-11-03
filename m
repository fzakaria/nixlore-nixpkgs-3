From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Sun, 03 Nov 2019 23:45:48 +0000
Message-ID: <72366.c549192118@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#issuecomment-549192118
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally zlib builds! But now CMake things don't configure, however (with the switch from `lld-link` to `ld.link`). `INFO:dialect_default[]` it gets running strings on a built binary in both cases. In the `lld-link` case it doesn't care, presumably because there is a "simulating MSVC" thing and the rules are all different. In the `lld.link` / `clang::toolchains::CrossWindows` case it does care, presumably cause it thinks it's more GNU like / MinGW or whatever.

My response is to try going full MinGW, like https://github.com/mstorsjo/llvm-mingw/issues/57, for now, so I am doing that's been done before and which is closer to what we've got.
