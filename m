From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicity: enable tests
Date: Sun, 19 May 2019 09:02:37 +0000
Message-ID: <60956.c493739582@nixpkgs.nixlore.dev>
In-Reply-To: <60956@nixpkgs.nixlore.dev>
References: <60956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60956#issuecomment-493739582
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those tests are taking quite a long time (a lot more than the build itself).

That's fine, IMHO. That's time well spent verifying that my preferred backup solution actually works. :-)

> And unfortunately it still fails on Darwin

I'd be happy to merge the current state as-is if you'd add `doCheck = !stdenv.isDarwin`. Then we'd have the test suite enabled on Linux'ish platforms at least.
