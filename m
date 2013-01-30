From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken pkg-config patch for Requires.private
Date: Wed, 30 Jan 2013 22:48:48 +0000
Message-ID: <292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a result of an error trying to package wayland and weston for nixpkgs, I discovered that the pkg-config in nixpkgs is built with a patch to change the behaviour for Requires.private recursion.

The patch in nixpkgs prevents cflags from Requires.private libs to be output when calling pkg-config --cflags, which was the problem I hit. Other packages rely on this behaviour, as commented in [c6d9ead04755d35decd4051c2667ca9f9a440f89].

I don't understand the comment from Eelco in [1e6622f4d5d500d6e701bd81dd4a22977d10637d] where he says that not using the patch would result in additional runtime dependencies. Calling vanilla pkg-config --libs doesn't recurse into Requires.private. If I understand correctly, what the (current version) patch from the bug mentioned on that commit does is allow --exists to succeed even when Requires.private libs are not found (which only makes sense if you use --libs but not --cflags).

Am I missing something or could we drop the patch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292
