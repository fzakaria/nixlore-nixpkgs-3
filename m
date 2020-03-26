From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Thu, 26 Mar 2020 08:28:40 +0000
Message-ID: <80671.c604296145@nixpkgs.nixlore.dev>
In-Reply-To: <80671@nixpkgs.nixlore.dev>
References: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671#issuecomment-604296145
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> realpath()  expands  all symbolic links and resolves references to `/./`, `/../` and extra `/` characters in the null-terminated string named by path to produce a canonicalized absolute pathname. **The resulting pathname is stored as a null-terminated string**, up to a maximum of PATH_MAX bytes, in the buffer pointed to by resolved_path.  The resulting path will have no symbolic link, /./ or /../ components.

Yes, I mostly wondered how reliable is null termination in the exact PATH_MAX case

>If you look at the [glibc implementation](https://sourceware.org/git/?p=glibc.git;a=blob;f=stdlib/canonicalize.c;h=cbd885a3c59ecbc7f5781c68a4fc5b522890e17d;hb=d614a7539657941a9201c236b2f15afac18e1213#l43), the terminating `\0` is written unconditionally before a successful return.

Should we check any other libc? Is Darwin libc inside the open part?
