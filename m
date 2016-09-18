From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sun, 18 Sep 2016 20:43:21 +0000
Message-ID: <18712.c247875810@nixpkgs.nixlore.dev>
In-Reply-To: <18712@nixpkgs.nixlore.dev>
References: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712#issuecomment-247875810
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great!

Yes, I totally understand the patch is absolutely non-trivial. While all I did was taking the 3 (out of 4 - I've ignored the OS X one) patches from the upstream's linked bug, applying them to the vanilla sources (resolving trivial merge conflicts and ignoring images as `patch` doesn't handle binaries), then replacing newer-style `imgLoader::NormalLoader` back to `do_GetService("@mozilla.org/image/loader;1")` and running `diff` on the result, it's still a complicated mess.

For ≤49, I guess it would make sense to make libnotify support optional (like it's with `enableGTK3` etc) and opt-in, though — because of the bug, not everyone would appreciate silent loss of notifications to the OS integration. (Any chance of v50 inclusion in unstable? What's the policy on this?)

Thanks a lot!
