From: "emmanuelthome" <emmanuelthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Thu, 05 Sep 2019 06:25:28 +0000
Message-ID: <45299.c528217650@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-528217650
X-GitHub-Login: emmanuelthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. I'd like to know if there's any misbehaviour identified in this bug report that I must make sure to fix before I release a new version.
What I see is that under circumstances that are not clear to me, you get a compilation error with mul2t complaining about missing sse2 support, even though you passed --disable-hardware-specific-code (whence mul2t should not be a compiled unit at all).
If this happens with released gf2x-1.2, then I don't see how this can happen, and I can't reproduce it.
