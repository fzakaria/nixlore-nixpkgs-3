From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Sat, 19 Nov 2016 16:50:10 +0000
Message-ID: <20461.c261724827@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261724827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvmPackagesSelf.llvm` won't build for me if switched to 3.9:

```
/tmp/nix-build-llvm-3.9.0.drv-0/llvm/projects/compiler-rt/lib/tsan/dd/dd_interceptors.cc:226:20: error: redefinition of 'realpath'
INTERCEPTOR(char*, realpath, const char *path, char *resolved_path) {
                   ^
/nix/store/7lmqs27llkmmzd8lczjrhq805w48zp15-glibc-2.24-dev/include/bits/stdlib.h:37:8: note: previous definition is here
__NTH (realpath (const char *__restrict __name, char *__restrict __resolved))
```
