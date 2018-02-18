From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: fix cross compilation after switch to gcc 7
Date: Sun, 18 Feb 2018 23:55:01 +0000
Message-ID: <35091.c366559888@nixpkgs.nixlore.dev>
In-Reply-To: <35091@nixpkgs.nixlore.dev>
References: <35091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35091#issuecomment-366559888
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps "overrideCC" (or a new variant) should check the platform of the compiler?

As-is I think more or less all of its usage will result in this sort of breakage, and generally not be very clear why :).

If nothing else, I think it'd make sense to replace all uses of "overrideCC X Y" with "overrideCC X buildPackages.Y"; although perhaps there are a few exceptions.  Does that sound good? I can put together a PR doing so if that'd be useful.

EDIT: I had overrideCC argument order wrong :)
