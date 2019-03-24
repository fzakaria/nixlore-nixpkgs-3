From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault opening alsalib
Date: Sun, 24 Mar 2019 12:56:52 +0000
Message-ID: <57742.c475956302@nixpkgs.nixlore.dev>
In-Reply-To: <57742@nixpkgs.nixlore.dev>
References: <57742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57742#issuecomment-475956302
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thread 1 (LWP 952):
> #0  0x00007f5652484948 in _dl_relocate_object ()
>    from /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/ld-linux-x86-64.so.2
> #1  0x00007f565248c7b9 in dl_open_worker ()
>    from /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/ld-linux-x86-64.so.2
> #2  0x00007f564fc7d581 in _dl_catch_error () from /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libc.so.6
> #3  0x00007f565248bfb7 in _dl_open ()

Hm, it would be interesting to see what `LD_LIBRARY_PATH` is set to at that point.

Also, I'm not convinced with the diagnosis from just the above, I would also check via `strace`.
