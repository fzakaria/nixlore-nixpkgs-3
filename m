From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM runtime dependency library is not found when linking application
Date: Wed, 22 Feb 2017 09:09:39 +0000
Message-ID: <23042.c281611129@nixpkgs.nixlore.dev>
In-Reply-To: <23042@nixpkgs.nixlore.dev>
References: <23042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23042#issuecomment-281611129
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had `llvmPackages.clang` in `environment.systemPackages` in the system configuration. That somehow does not work. When it is explicitly added to the _nix-shell_, it just works.

```
$ nix-shell -p llvmPackages.{llvm,clang}

$ clang++ -g -O3 toy.cpp `llvm-config --cxxflags --ldflags --system-libs --libs core` -o toy
warning: unknown warning option '-Wno-maybe-uninitialized'; did you mean '-Wno-uninitialized'? [-Wunknown-warning-option]
1 warning generated.
```

If I want to compile with GCC I have to add the package `gcc` (instead of `llvmPackages.clang`) to the nix-shell.

Issue https://github.com/NixOS/nixpkgs/issues/23039 has comments on why some hooks are not triggered when a package is put in `environment.systemPackages`, but they are when used in `nix-shell`.
