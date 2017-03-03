From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build can't build Haskell executables that depend on postgresql-libpq
Date: Fri, 03 Mar 2017 17:49:42 +0000
Message-ID: <23454.c284022367@nixpkgs.nixlore.dev>
In-Reply-To: <23454@nixpkgs.nixlore.dev>
References: <23454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23454#issuecomment-284022367
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this also begs the independent question:

Does it make sense that adding `postgresql` to my build inputs automatically adds the `-L` flag to the `.../lib/` path containing `libpq.a`?

Because I currently have the problem (as apparent from my `buildDepends` comment above) that as soon as any package depends on `postgresql`, I'm screwed (unless I add `postgresql.lib` as one of the very first build depends, as done in my workaround), because it'll put the static lib onto `-L`.

I'd like to be able to depend on `postgresql` only to get the binaries in scope, and have it not add stuff to my `-L` paths.

Does this mean that the `-lib` split is not going far enough, and that we should have something like `postgresql`, `postgresql.lib` and `postgresql.staticlib` instead? Or am I missing something?
