From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Tue, 30 Jan 2024 04:55:38 +0000
Message-ID: <24137.c1916075125@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-1916075125
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for linking to my post.

The post describes a series of hideous hacks to fix the problem for me, and is limited to solutions that don't require me to rebuild the world. They're clearly not appropriate for Nixpkgs, but it's not obvious how to fix it in Nixpkgs because of the circular dependency.

I think my best proposal would be:
- Build and package `libXcursor` in `libX11` so that the two .so files appear in the same directory.
- If necessary (I suspect it is necessary), add `$ORIGIN` to the rpath of `libX11.so` so that when libX11 calls dlopen, it looks in its own directory and finds `libXcursor.so`.

If people think this has a shot of getting accepted, I can test it out and make a PR. I'm way out of the loop so not sure who to ask about this stuff.
