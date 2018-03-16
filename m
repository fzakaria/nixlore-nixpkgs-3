From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use non-official branding by default for Pale Moon
Date: Fri, 16 Mar 2018 22:47:51 +0000
Message-ID: <36917.c373865163@nixpkgs.nixlore.dev>
In-Reply-To: <36917@nixpkgs.nixlore.dev>
References: <36917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36917#issuecomment-373865163
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with using bundled libraries is that it makes tracking CVEs in those libraries impossible, and trademark policy specifically prohibits patching source code, so we can't patch it ourselves without debranding. Also, see [Debian thread](https://lists.debian.org/debian-project/2015/03/msg00016.html) and [FreeBSD thread](https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=225717).

It would be nice if Pale Moon distributed patches on top of modern versions of libraries that we could apply. Even if we were to leave Pale Moon as is, it probably should be under `licenses.unfree`, because modifications under that branding are not allowed, similar to Thunderbird: https://github.com/NixOS/nixpkgs/blob/25473a61ae3a1b35c73ef60651df356c0196c27b/pkgs/applications/networking/mailreaders/thunderbird/default.nix#L183

That would cause it to not be built on Hydra, so it seems to be a better idea to debrand it from user's perspective.

For example, we currently have jemalloc patch to make it work on aarch64, sqlite in Pale Moon is one minor version (three months) behind, NSPR is two minor versions (6 months) behind, etc. Also even though I couldn't find unpatched CVEs, I think it's important to be able to patch code that we ship without asking for permission.

That said, @mattatobin raises a valid concern: since Pale Moon patches third-party libraries for compatibility with older Gecko, there might be a point in the future where our builds that use native libraries destabilize to the point where we would have to keep older versions of the libs, or patch ourselves, or drop Pale Moon from the tree.

In that case, someone can contribute `palemoon-bin` derivation that runs Pale Moon in FHS environment, that would make it possible to use official branding, without having to build it by yourself. But as of source-based derivation, defaulting to system libraries and New Moon branding seems to be the best option.
