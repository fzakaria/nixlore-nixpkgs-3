From: "dreamer" <dreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Fri, 08 May 2020 09:43:42 +0000
Message-ID: <85744.rc422049958@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc421875134@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc421875134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r422049958
X-GitHub-Login: dreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ autoconf autoconf-archive automake SDL2 libGL libGLU libogg opusfile alsaLib SDL2_net ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  preBuild = ''
> +    buildFlagsArray=( "CXXFLAGS=-O3 -DNDEBUG" )

Both are required for release builds (in fact more compilation flags might be beneficial, with different sets per architecture, but simple `-O3 -DNDEBUG` is good enough across the board and good enough for the first release :)

Explanation:
- `NDEBUG` is standard POSIX-defined flag, that should be used for *all* C/C++ projects providing release binaries. [GNU doc](https://www.gnu.org/software/libc/manual/html_node/Consistency-Checking.html).
- `-O3` - the codebase is written in a way, that's very heavily affected by compiler optimizations; this level enables some crucial ones (like loop unrolling, switch/loop unrolling, vectorization, predictive commoning, etc)

One more note: dosbox-staging is mixed C/C++ codebase, so please use:
```
CFLAGS=-O3 -DNDEBUG
CXXFLAGS=-O3 -DNDEBUG
```
