From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Thu, 14 Mar 2019 13:33:29 +0000
Message-ID: <57519.c472855704@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-472855704
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've wanted this for a long time. A few comments:

* We should *not* provide a different `/bin/sh` in the chroot, that's just asking for confusion and random shell script breakage. It should be the same shell (i.e. bash) as in a regular environment.

* I don't really like the name "chroot", something like "confine[ment]" or "restrict" seems better. Conceptually we're not providing a completely different filesystem tree but a restricted view of the same tree.

* What's the use case for `chroot.packages`? If a store path doesn't appear in the closure of the exec commands, then how would they even be able to find that path? (BTW we probably should take the closure of the whole unit rather than just the exec commands, to handle things like `Environment` variables).

* We should convert a few services (e.g. PostgreSQL) to use this. (That will also provide some validation.)
