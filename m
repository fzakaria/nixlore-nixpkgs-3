From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: support cross-compilation to x86_64-pc-mingw32
Date: Thu, 15 Aug 2019 08:39:22 +0000
Message-ID: <66613.rc314220613@nixpkgs.nixlore.dev>
In-Reply-To: <66613.rc314170032@nixpkgs.nixlore.dev>
References: <66613@nixpkgs.nixlore.dev> <66613.rc314170032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66613#discussion_r314220613
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/pthread-w32/default.nix b/pkgs/os-specific/windows/pthread-w32/default.nix
> @@ -1,61 +1,29 @@
> [...]
> 
> -    license = stdenv.lib.licenses.lgpl21Plus;
> +  meta = with stdenv.lib; {
> +    description = "POSIX threads library for Windows";
> +    homepage = "https://sourceware.org/pthreads-win32";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ yegortimoshenko ];
> +    platforms = platforms.windows;

It probably was, `nix-build '<nixpkgs>' -A pkgsCross.mingwW64.windows.pthreads --no-out-link` fails on `No rule to make target 'w32api.h.in', needed by 'w32api.h'` as of recent master.
