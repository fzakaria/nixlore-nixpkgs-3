From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 16:04:34 +0000
Message-ID: <34645.c365313095@nixpkgs.nixlore.dev>
In-Reply-To: <34645@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#issuecomment-365313095
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill I am pretty sure systemd was never compatible with musl libc.

certainly not but it was possible to patch it into something that would at least build and "work" in whatever limited sense is appropriate, previously this PR made heavy use of patches from OE (OpenEmbedded) to do this for systemd 234, but more work will need to be done for 237.

Dropping that for now is probably for the best anyway, I more or less blindly applied all of their patches just to see if it would build and never revisited it... doing this right will take some effort and can follow later.  As you say systemd is known for not working with musl so leaving it unsupported for now is reasonable.

I was just grumpy I had it building and staging update broke things --and that my attempts to preserve this PR's support for building systemd was foiled by systemd finding new and exciting ways to be difficult :).
