From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 20 Oct 2015 06:47:03 +0000
Message-ID: <7701.c149451738@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-149451738
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a few dozen commits not pushed to the official branch yet (just my github fork). Perhaps I should be pushing more often, but my workflow has been that many commits are tentative/WIP and I later --fixup them when I find problems, and occasionally I rebase and push a part of history I decide not to change anymore...

> exciting new bugs

Ha, sounds like phoronix should write about this branch then :-) I will review your changes during this week, I believe.

A mass-rebuild issue that I haven't resolved yet: `gcc.lib` doesn't work as expected. Some packages don't find it (need to be added explicitly) and some link statically instead, e.g. pcre is blown by ~1.5 MB of static libstdc++ (as a regression in `closure-size`). I plan to review cc-wrapper for that. EDIT: it's possible there won't be a perfect/easy solution integrating both static and dynamic libs, because libtool requires that `*.a` and `*.so` are in the very same directory as the corresponding `*.la`.
