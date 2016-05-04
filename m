From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust no longer builds from snapshots
Date: Wed, 04 May 2016 12:07:31 +0000
Message-ID: <15199.c216840872@nixpkgs.nixlore.dev>
In-Reply-To: <15199@nixpkgs.nixlore.dev>
References: <15199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15199#issuecomment-216840872
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I envision something like this:
1. Use [binary stable release](https://www.rust-lang.org/downloads.html) to bootstrap our stable version.
2. Use stable version to build beta and master.

I don't have much time now to look at it, but I suppose it won't be very hard -- rename "snapshot" to "bootstrap" or something like this for clarity, change URL and the first point is done. The second point is the actual improvement (less usage of binary blobs) and may require a bit more work (but I think should be simple, too).
