From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia`, `libgit2-glib` (and therefore `gitg`) broken by `libgit2` upgrade
Date: Tue, 11 Apr 2017 12:43:46 +0000
Message-ID: <24807.c293248277@nixpkgs.nixlore.dev>
In-Reply-To: <24807@nixpkgs.nixlore.dev>
References: <24807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24807#issuecomment-293248277
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `julia`:

```
Exception running test libgit2 :
On worker 3:
LoadError: ReadOnlyMemoryError()
while loading /tmp/nix-build-julia-0.5.0.drv-0/julia-0.5.0/test/libgit2.jl, in expression starting on line 130
ERROR: LoadError: Some tests exited with errors.
 in (::##11#19)() at /tmp/nix-build-julia-0.5.0.drv-0/julia-0.5.0/test/runtests.jl:72
 in cd(::##11#19, ::String) at ./file.jl:59
while loading /tmp/nix-build-julia-0.5.0.drv-0/julia-0.5.0/test/runtests.jl, in expression starting on line 26
make[1]: *** [Makefile:12: all] Error 1
make[1]: Leaving directory '/tmp/nix-build-julia-0.5.0.drv-0/julia-0.5.0/test'
make: *** [Makefile:575: testall] Error 2
builder for ‘/nix/store/s68vjaiwv2mcfkns5hsr6wzpfxrm04p4-julia-0.5.0.drv’ failed with exit code 2
error: build of ‘/nix/store/s68vjaiwv2mcfkns5hsr6wzpfxrm04p4-julia-0.5.0.drv’ failed
nix-env failed with error code 100.
```
