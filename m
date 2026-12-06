From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Sun, 06 Dec 2026 19:03:12 +0000
Message-ID: <598316.c7463018036@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7463018036
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206190312.2EYrUP_e1ojK6vsuiLh59IAFDmI3nWBQMwtBYDSLm6Y@z>

> @reckenrode Generally looks good for me. But I though, you could add yourself as `llvm-mingw` maintainer. Because most of wine maintainers haven't access to OSX machines to test/debug/properly maintain

Currently, this only builds on aarch64-linux. The Darwin support is being restored in https://github.com/NixOS/nixpkgs/pull/596152.

If it would help the other maintainers with testing (e.g., because not everyone has access to an aarch64-linux builder), I am testing another change that would also use this toolchain to build on x86_64-linux. Wine doesn’t have to use GCC. If we did that, it would let Wine drop all the `mingwGccs` stuff. If there’s interest, I can add that to this PR.

(I could make it configurable whether Wine builds with MinGW GCC or MinGW LLVM, but Wine already has way too many exposed options. I don’t see why a user should care whether GCC or Clang was used to build the Windows DLLs.)

> The main weird package is this one, Wine. Wine is Linux package, but requires a Windows toolchain. In my view having a top-level mingw package isn't great, and would prefer to see it under pkgsCross.mingw-msvcrt-x86_64.llvm so that people are not encouraged to use it.

I could keep it private to Wine. Would that mean FEX should have separate builds for arm64ec-windows and aarch64-windows, which Wine would then combine to provide support for x86/_64 emulation? The current PR builds for the Darwin (and could for Linux) via an LLVM MinGW toolchain. That’s it’s public (to avoid duplicating it across packages).

> The ideal scenario (in my mind) would be we build the Windows packages needed for wine with release-cross, the native components with the base package set, then have a package that isn't built with Hydra that combines them. That makes sure that all the package sets are separated. This is what is done with the wasm tree-sitter packages for nvim & with Navidrome plugins.

How, more or less, DXVK is packaged?
