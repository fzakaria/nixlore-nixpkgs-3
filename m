From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding pkgconfig as described in manual breaks kernel compilation with make
Date: Fri, 10 May 2019 20:31:42 +0000
Message-ID: <59929.c491421290@nixpkgs.nixlore.dev>
In-Reply-To: <59929@nixpkgs.nixlore.dev>
References: <59929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59929#issuecomment-491421290
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be caused by this change in the kernel: https://github.com/torvalds/linux/commit/056d28d135bca0b1d0908990338e00e9dadaf057. With this recent change, the kernel tries to use `pkg-config` to find include and library flags for libelf, and fails back to the old behavior of assuming it's available in the default include/library directories.

Running `pkg-config libelf --cflags` within `nix-shell -p libelf pkgconfig` shows something like: `-I/nix/store/vzrw2p1lbskw8ri16rqjhyqg9qp62glw-libelf-0.8.13/include/libelf -I/nix/store/vzrw2p1lbskw8ri16rqjhyqg9qp62glw-libelf-0.8.13/include`. These are `-I` flags so the compiler does not treat them like system includes and does not inhibit warnings from these headers.

Making `pkg-config` available makes the kernel use those `-I` flags, so libelf is included normally, leading to the warning and error, presumably because some kernel makefile adds `-Werror=undef` to compiler flags. Without `pkg-config` available, the libelf headers are found through include paths added automatically by `mkDerivation` which are `-isystem` flags so warnings from those headers are ignored.

I see different ways to fix this:
- Patch the libelf `.pc` file to use `-isystem` instead of `-I`.
- Patch libelf headers to not produce those warnings.
- Patch the kernel to disable those warnings before including libelf (and re-enable).

Any opinions?
