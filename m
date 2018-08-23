From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Thu, 23 Aug 2018 01:37:14 +0000
Message-ID: <36947.c415248382@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-415248382
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no way the abomination that grovels deeply in the internals of the GCC build system can or should be used. Especially considering the fact that the current problems are caused by a version mismatch between `libgcc_s.so` and the GCC version used, that is the exact opposite approach that should be taken. 

`libgcc` (and other compiler support libraries like `libatomic`) are GCC's own private property. Programs should be finding it from `${gcc.lib}/lib/libgcc.so` so that it always matches the version of GCC that was used to compile it. The real annoying problem that makes fixing this not so easy is various binary packages that used to find `libgcc.so` from the `glibc` output break and need to be fixed by having `${gcc.lib}/lib` added to their RPATH.
