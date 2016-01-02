From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Spreadsheet crashes while try to set border to cell(s)
Date: Sat, 02 Jan 2016 16:22:55 +0000
Message-ID: <12069.c168403646@nixpkgs.nixlore.dev>
In-Reply-To: <12069@nixpkgs.nixlore.dev>
References: <12069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12069#issuecomment-168403646
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think your system libs different that my..
> for example my glibc is 2.21
> (gdb) backtrace 
> #0  0x00007f160f220cc8 in pthread_cond_timedwait@@GLIBC_2.3.2 () from /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libpthread.so.0
> 
> What version of your glibc?

I have multiple. Well, what is the path to your LibreOffice? Maybe I can 
get the exact same closure from cache…

I think when I ran LibreOffice from 15.09 release, it got glibc 2.21.

/nix/store/r5kd93xi2pwpycaj1jlimfgzrhslyryl-glibc-2.21 to be precise.

I do hope the problem is not about video driver difference (there are 
two actually global things: session like DBus etc., as I am on
not-exactly-NixOS, and video stack where rolling back is some amount of
hassle, although unlike NixOS I can try rebuilding and running a second
X11 session).
