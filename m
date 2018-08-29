From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Wed, 29 Aug 2018 19:27:17 +0000
Message-ID: <45682.c417075523@nixpkgs.nixlore.dev>
In-Reply-To: <45682@nixpkgs.nixlore.dev>
References: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682#issuecomment-417075523
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not just add git for now?

There are a couple of other issues in 1.1.0 which cause the build to fail:
* `-Werror` is specified in `CMakeLists.txt`, but the compiler emits several warnings (assume upstream use an older compiler)
* The installPhase tries to `rm /nix/store/aq6njh14lqfwf7034y39xwf8ypglk9yr-opencolorio-1.1.0/lib/*.a`, but no files match the glob.

The first can be fixed by removing the offending `Werror`s after unpacking (I tried various permutations of `-DCMAKE_CXX_FLAGS=-Wno-error=unused-function -Wno-error=deprecated-declarations`, but I can't get it to pass the two space-separated flags through without dropping the second one)
I haven't worked out how to fix the second issue yet.
