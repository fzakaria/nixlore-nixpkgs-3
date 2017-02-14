From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Tue, 14 Feb 2017 10:42:48 +0000
Message-ID: <18995.c279672790@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-279672790
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not desirable to have `nix-shell` behave very different from a regular build. The whole point of `nix-shell` after all is to get an interactive build environment that is otherwise identical to a regular Nix build.

Not supplying `-O` when debug symbols are requested doesn't sound right either. I do optimized builds with debug symbols all the time... After all, it's pretty useful to be able to get meaningful results out of a production core dump.

**However:** The real issue here is that `add-hardening.sh` adds `-O2` *after* the user's CFLAGS. So you might think you're building with `-O3`, but you're not. That's a pretty critical bug...

A possible fix would be for `add-hardening.sh` to not add `-O2` if any previous `-O` flag was seen.
