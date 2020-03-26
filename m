From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Thu, 26 Mar 2020 02:46:29 +0000
Message-ID: <80671.c604196854@nixpkgs.nixlore.dev>
In-Reply-To: <80671@nixpkgs.nixlore.dev>
References: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671#issuecomment-604196854
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm. If we ignore `ENAMETOOLONG`, what happens if a user-owned static content directory contains a symlink to `/nix/store/a…a-` of length `PATH_MAX`? Won't `* ptr2 = '\0';` lead to out-of-bounds write in non-user-owned Nginx process?

`ptr2` is accessing/modifying memory allocated by `ngx_realpath` and what we're overwriting here is the `-` character plus the following `\0` via `*ptr2`.

So let's say `real` is `/nix/store/foo-` then we have the following:

```c
// /nix/store/foo-\0
//           ^ ptr1
*ptr1 = '"';
// /nix/store"foo-\0
//           ^ ptr1
ptr2 = ngx_strchr(ptr1, '-');
if (ptr2 == NULL) { /* abort... */ }
//           v ptr1
// /nix/store"foo-\0
//               ^ ptr2
*ptr2++ = '"';
//           v ptr1
// /nix/store"foo"\0
//                ^^ ptr2
*ptr2 = '\0';
//           v ptr1
// /nix/store"foo"\0
//                ^^ ptr2
```

This of course is under the assumption that `real` is *always* 0-terminated, which I think it's safe to assume since it's documented in the `realpath(3)` manpage (`ngx_realpath` is an alias):

> realpath()  expands  all symbolic links and resolves references to `/./`, `/../` and extra `/` characters in the null-terminated string named by path to produce a canonicalized absolute pathname. **The resulting pathname is stored as a null-terminated string**, up to a maximum of PATH_MAX bytes, in the buffer pointed to by resolved_path.  The resulting path will have no symbolic link, /./ or /../ components.

If you look at the [glibc implementation](https://sourceware.org/git/?p=glibc.git;a=blob;f=stdlib/canonicalize.c;h=cbd885a3c59ecbc7f5781c68a4fc5b522890e17d;hb=d614a7539657941a9201c236b2f15afac18e1213#l43), the terminating `\0` is written unconditionally before a successful return.

> (GitHub UI is always broken, so I cannot put the comment where it belongs, as the key point is the unchanged part of the patch that is not intended for the new context).

No problem, I usually work on the checked out branch (in a worktree) anyway, so it's easy enough to follow. :-)
