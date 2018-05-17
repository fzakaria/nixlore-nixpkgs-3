From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/gcc ng
Date: Thu, 17 May 2018 06:59:56 +0000
Message-ID: <40637.c389765249@nixpkgs.nixlore.dev>
In-Reply-To: <40637@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637#issuecomment-389765249
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 as I mentioned earlier...

This is a rather rough cut, and it doesn't allow me to build packages with it yet, due to some missing headers (e.g. mingw-w64) isn't properly injected into the CFLAGS, and as such building packages like `zlib` will fail with `<stdio.h>` not found.

The general idea:
1. configure gcc and build gcc (`all-gcc`) **out of tree**.
2. collect the build results and the source, and call this `-prebuilt`.
3. Use `-prebuilt` to actually install gcc (`install-gcc`) -- This is a gcc, with no libgcc, and no libc.
4. Build the libc (in my case that's msvcrt) -- now we have a gcc, with no libgcc, but a libc.
5. Build any additionally needed libraries (e.g. winpthreads)
6. Use `-prebuilt` to build libgcc (`all-target-libgcc` and `install-target-libgcc`). *We could also build any other gcc component here, based off of the prebuilt tree*.

Finally use 1+4+5+6 to actually have a proper cross gcc.

Any suggestions are welcome!

---

PS: Yes, I tried to make this work in the existing gcc expression. I tried to follow the GNU/Hurd appraoch with the libpthreadCross, but could not make it work without constantly running into include/library issues.
