From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Mon, 18 Jun 2018 14:43:38 +0000
Message-ID: <42087.c398078657@nixpkgs.nixlore.dev>
In-Reply-To: <42087@nixpkgs.nixlore.dev>
References: <42087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42087#issuecomment-398078657
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not. One failure mode that just occurred to me:

If a redundant device is missing, then `zpool import` might succeed with the pool in a degraded state, possibly with zero redundancy. I asked in #zfs, and they don't believe it'll automatically fix itself, so we need code for that case as well.

Using the udev dependencies would be a possible workaround, but I can't find documentation on that, plus we'd have the opposite problem of failing to boot if a single disk in a redundant pool has failed. Maybe. At least I can test that; it might time out and proceed to boot anyway.

Please don't accept this PR yet; I want to do some testing. I'll get back to you in <1 day.
