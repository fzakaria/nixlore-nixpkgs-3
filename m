From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/47] Windows/OS X cross builds generalization and cleanup.
Date: Wed, 12 Mar 2014 12:44:42 +0000
Message-ID: <1928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1928
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a merge of my cross-building branches for OS X and Windows (MinGW-w64) and this branch is for working on generalization of both cross-builds and also cleaning up old cruft.

Also, again, I'd welcome any comments/ideas/suggestion on that topic (already asked for that in #1876).

The remaining todos/questions for after the merge for 14.04 are:
- Add a `stdenv.isDarwinTarget`, `stdenv.isLinuxTarget` and `stdenv.isWindowsTarget` which essentially are something like for example `isWindows = if stdenv ? cross then stdenv.cross.libc == "msvcrt" else stdenv.isWindows`, so if you're not cross-compiling, the `*Target` attribute reflects the native architecture.
- Remove old MinGW(32)-specific stuff. Non-MinGW-w64 builds are broken right now anyway and if noone starts to shed a tear, I'm going to remove it as MinGW-w64 is able to compile to 32 _and_ 64 bit PE.
- Check whether things such as `opensslCrossSystem` are still necessary and why they were introduced in the first place.
- Enable running of tests using `runInWindowsVM` and `runInMacOSXVM`.
- Clean up `release-cross.nix`.
- Improve cross-building with cmake.
- Evaluate use of --with-sysroot for _all_ cross-architectures in `gcc-stage-final` (according to the GCC 
  docs, the options `--with-headers` and `--with-libs` are [deprecated](http://gcc.gnu.org/install/configure.html#TOC3)).
- Maybe allow to assign/match platform meta attributes with cross targets?

I've added a jobset for [native builds](https://headcounter.org/hydra/jobset/aszlig/cross-win-osx) and for [cross builds](https://headcounter.org/hydra/jobset/aszlig/nixpkgs-cross) on my Hydra. The latter only consists of x86(_64) NixOS machines, so I can't test whether anything breaks something like for example native Darwin builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1928
base-commit: 1ccb3c07316084983a34507e8324df1a5c4c4bd4
