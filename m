From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Wed, 07 Aug 2019 16:10:34 +0000
Message-ID: <65802.c519165166@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519165166
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my limited (and just aquired, mostly from [here](https://siddhesh.in/posts/malloc-per-thread-arenas-in-glibc.html)) knowledge about how memory areas are used, I don't quite understand why this would cause a problem. Since @vcunat's machine has dynamic overcommit, shouldn't the virtual memory size be more or less irrelevant?

Another data point: I cannot reproduce the issue when setting `GLIBC_TUNABLES=glibc.malloc.arena_max=1024` and increasing the thread count to `16` (while still only having 4 cores though).
