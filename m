From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Mon, 06 May 2019 21:00:44 +0000
Message-ID: <24844.c489774965@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-489774965
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What no one here has pointed out before is that for a library `L` and library path `P`, the loader check for the library at the following paths (the `haswell` part surely depends on the runtime CPU, not sure about `tls`):
- `P/tls/haswell/x86_64/L`
- `P/tls/haswell/L`
- `P/tls/x86_64/L`
- `P/tls/L`
- `P/haswell/x86_64/L`
- `P/haswell/L`
- `P/x86_64/L`
- `P/L` (where the library is most likely to be found)

My impression is that few or no packages in NixOS have libraries in these machine directories (this is something to be checked over the entire nixpkgs). If this is indeed completely unused, then we can patch or configure glibc to not look in machine directories.

Another interesting thing is that for every failing `open()` call it also calls `stat()` on the corresponding directory. From [the code](https://github.com/bminor/glibc/blob/master/elf/dl-load.c#L1757) we can see that it does this in order to remember whether the directory exists. If it does not it will not look in this directory again. This can easily be seen in `strace`, all those nonexisting machine directories will only be consulted once for every library path. This means that eliminating machine directory checks would improve performance of library searching less than 8x, but I think it would still be very significant.

Another thing to be aware of is that absolute linking can only be done when the linked library does not have variants in machine directories (either by actually checking all potential machine directories, or just assuming nothing in NixOS uses them).

I think I will try making glibc not check machine directories and see what happens.
