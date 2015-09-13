From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 19:43:04 +0000
Message-ID: <9840.c139911954@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139911954
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x338} ---

The error code here (`SEGV_MAPERR`) suggests that some symbol was not resolved correctly. I'm guessing that it has something to do with this:

> open("/home/sven/libgl-shim/libatiadlxx.so", O_RDONLY|O_CLOEXEC [wait(0x857f) = 26449] WIFSTOPPED,sig=133 ) = -1 ENOENT (No such file or directory)

This is that library that it's trying to `dlopen` (or something). It never does successfully load this library. I still think you need to copy it to `$HOME/libgl-shim` for the drivers to find it. You should patch it the same way we did with libGL: set its RPATH, run the Nix ldd on it, and `--add-needed` (by absolute path) any libraries that are still missing.
