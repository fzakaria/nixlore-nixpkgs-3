From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Always cross compile
Date: Wed, 28 Dec 2016 18:06:39 +0000
Message-ID: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exherbo, another linux distribution that has done good work with cross-compiling, always builds cross compilers---i.e. `--host` `--build` and `--target` are always passed to gcc's build system even if some of those platforms are the same: http://git.exherbo.org/arbor.git/tree/packages/sys-devel/gcc/gcc.exlib#n187. The big advantage here is by using the cross-compiling code path in all cases, there's less to maintain, and actual cross compilation is less likely to rot assuming native compilation will always be better tested.

~~In https://github.com/NixOS/nixpkgs/pull/21268 (specifically https://github.com/NixOS/nixpkgs/pull/21268/commits/633feb4e39a24c7da9ff4ae1b5f4219e0c2a1bb6 but I'll probably rebase at some point breaking that link), I introduce always-defined `buildPlatform` `hostPlatform` and `targetPlatform` for the same reasons (I keep around nullable `crossSystem` and not-always present `stdenv.cross` for compatibility). So if/when that PR is merged would be a good time to tackle this.~~ that PR will probably be closed as a bunch else happened separately, including always defining `buildPlatform` `hostPlatform` and `targetPlatform` and removing `crossSystem` and `stdenv.cross` altogether.

Naturally this would be a gcc-caused mass rebuild on Linux. Darwin shouldn't be as affected as LLVM, by default, includes all the targets we care about.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21471
