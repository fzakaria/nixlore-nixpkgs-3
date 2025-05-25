From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 25 May 2025 12:13:23 +0000
Message-ID: <61575.c2907790783@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-2907790783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would be very surprising to me to get stuff that was not actually fully staticly linked out of pkgsStatic.

I do agree, but we need to find the right place to draw the line:
- This is already the case for darwin, because it links to the OS' libc or so. Not fully static, ever.
- What about something like `pkgsStatic.python3`? The `python3` binary is statically linked - but what about its standard library, which is part of the package as `.py` / `.pyc` files? Those are loaded dynamically at run-time.
- What about things like `linux-pam`, which, I think, don't even make sense without the ability to load shared modules?

I feel like most users would be more surprised if those things were not available at all in pkgsStatic.

So, creating a truly, fully static package set, where you can copy the single binary of every package to a different system and it will continue to work... is probably mostly an illusion. There are always going to be some dependencies, the question is just which are OK and which are not.

Criteria could be:
- Everything within the same store path is OK. So python loading `.py` files from its own store path is fine, because the whole path can be distributed as one. Unfortunately the path to the store path is still hardcoded in the binary itself, so this doesn't quite work, yet. But it could be made to work if that path was looked up dynamically based on the binary's path.
- OS-provided things are OK, see darwin.

With this, shared modules would be OK in general, although the fact that musl needs to link to `libc.so` to actually load them would not. An odd situation to be in.
