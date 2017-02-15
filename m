From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhance separate-debug-info.sh to be compatible compatible with clang
Date: Wed, 15 Feb 2017 18:33:43 +0000
Message-ID: <22840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22840
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As seen in this build job https://travis-ci.org/NixOS/nixpkgs/jobs/201821348 (relevant section reproduced below for archival), `separate-debug-info.sh` fails on clang, which is unfortunate for packages that would otherwise be portable between linux and osx.

### Steps to reproduce

Include `separate-debug-info.sh` into a osx-enabled build, as seen here: https://github.com/NixOS/nixpkgs/pull/22824/commits/53985c5529fd2b19bd1a76887f05a5c1197dc2da

### Faillog

```
===> LD
clang-3.7: warning: argument unused during compilation: '-Wa,--compress-debug-sections'
ld: unknown option: --compress-debug-sections=zlib
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22840
