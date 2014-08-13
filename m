From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Licenses: prefer spdx.org and improve docs
Date: Wed, 13 Aug 2014 09:22:00 +0000
Message-ID: <3408.c52026608@nixpkgs.nixlore.dev>
In-Reply-To: <3408@nixpkgs.nixlore.dev>
References: <3408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3408#issuecomment-52026608
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that's not quite correct. We use more licenses than those listed under `lib.licenses` but precisely because they weren't put into `lib.licenses` to begin with, it is now difficult to say what's needed.

Simply look at the large list of licenses I didn't convert as part of https://github.com/NixOS/nixpkgs/issues/2999 . There are many licenses which are perfectly valid cases but we don't have a `lib.licenses` case for them. This then results in people looking at `lib.licenses` and going ‘ah, we only use these’.

So in light of this, I propose that more licenses are added as part of this PR with the lower bound covering everything I didn't convert in #2999. It seems to be that simply adding everything from spdx is the easiest (and the laziest) way rather than picking out specifics and possibly needing to add more later.
