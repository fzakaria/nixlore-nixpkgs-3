From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Fri, 17 Apr 2020 06:38:22 +0000
Message-ID: <82008.c615071401@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-615071401
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No; it complains about missing `libLLVM-8jl.so` which, apparently, doesn't get installed with the rest of the libraries for some reason (the install directory does contain `libLLVM.so` and `libLLVM-8.0.1jl.so`, both hanging symlinks to the same missing library). I'll see if I can just copy it over manually in install phase.

Update: If I manually copy over `libLLVM-8jl.so` in post-install phase, at least the REPL seems to work fine. Now running the tests from it.

Update 2: And, if run from the REPL, all tests pass except for
- [libgit2 problems](https://github.com/JuliaLang/julia/pull/35232);
- even with the patch above, some sort of libgit2 version mismatch in [this line](https://github.com/JuliaLang/julia/blob/b8e9a9ecc62ab49003bd4f1834771bdeb8cb1aa2/stdlib/LibGit2/test/libgit2.jl#L162);
- one test in `loading` that complains about a read-only filesystem;
- the datetime tests being unreasonably sensitive to the system's locale (pass with `LC_TIME=C`)
- and [a `TMPDIR` issue](https://github.com/JuliaLang/julia/issues/35343).

Now to test with 1.4.1

Update 3: Same results with 1.4.1
