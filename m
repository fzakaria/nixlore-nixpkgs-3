From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake cannot find ncurses
Date: Tue, 21 Feb 2017 13:59:03 +0000
Message-ID: <23039.c281351395@nixpkgs.nixlore.dev>
In-Reply-To: <23039@nixpkgs.nixlore.dev>
References: <23039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23039#issuecomment-281351395
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might have undesirable effects, I don't know any details. However, you could add it to your shell rc file, e.g.
```sh
source "$(nix-build --no-out-link -E 'with import <nixpkgs> {}; cmake')"/nix-support/shell-hook`
```
Not sure how well this would work and how badly it would break stuff though! It will also only work with bash.

One potential negative effect is that a buggy package could have an `exit` in its setup hook, which would break every attempt to run an interactive shell where it gets loaded. Of course it would also break nix-shell and any package using the broken one as a build dependency, so it would probably be quite easy to detect. Still kind of sucks if you can't get a shell!
