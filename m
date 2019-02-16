From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Sat, 16 Feb 2019 00:01:45 +0000
Message-ID: <55848.c464254598@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464254598
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building against libc++ statically involves linking in both `libc++_static` and `libc++abi` (a dependency of `libc++`). The standard way to do this seems to be with a linker script like this one that tells the linker that whenever it wants to link in libc++ statically it should link in those two instead.

If your linker doesn't support linker scripts you can manually link with `libc++_static` and `libc++abi`, but you're never going to be able to just say `-lc++`.

Reverting https://github.com/NixOS/nixpkgs/commit/72e1764199805ab6e602fa3762a4d95bfdf80cb8 will allow you to say `-lc++` instead of `-lc++_static`, but you're still going to have to link in `libc++abi` manually when you link statically (and anyone who just tries to link statically against `libc++` will break). A better workaround for a lack of linker script support might be to provide pkgconfig for `libc++`: `pkg-config --static --libs libc++` could return `-lc++_static -lc++abi`.
