From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 21:01:47 +0000
Message-ID: <64319.c508861549@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-508861549
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just realized that after changing `installPhase` to `postInstall` this is going to pick up a bunch more binaries, since we're basically running `cmake` on all of LLVM:

```
ls cling/bin
bugpoint      clang-cl               cling             lli-child-target  llvm-cov      llvm-dis        llvm-lib       llvm-modextract  llvm-PerfectShuffle  llvm-size        llvm-xray  scan-build
c-index-test  clang-cpp              count             llvm-ar           llvm-c-test   llvm-dlltool    llvm-link      llvm-mt          llvm-profdata        llvm-split       not        scan-view
clang         clang-format           FileCheck         llvm-as           llvm-cvtres   llvm-dsymutil   llvm-lto       llvm-nm          llvm-ranlib          llvm-stress      obj2yaml   verify-uselistorder
clang++       clang-import-test      git-clang-format  llvm-bcanalyzer   llvm-cxxdump  llvm-dwarfdump  llvm-lto2      llvm-objdump     llvm-readelf         llvm-strings     opt        yaml2obj
clang-5.0     clang-offload-bundler  llc               llvm-cat          llvm-cxxfilt  llvm-dwp        llvm-mc        llvm-opt-report  llvm-readobj         llvm-symbolizer  sancov     yaml-bench
clang-check   clang-rename           lli               llvm-config       llvm-diff     llvm-extract    llvm-mcmarkup  llvm-pdbutil     llvm-rtdyld          llvm-tblgen      sanstats
```

This is probably not desirable, maybe we should go back to overriding `installPhase` ?
