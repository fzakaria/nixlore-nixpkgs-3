From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 14:54:42 +0000
Message-ID: <63042.c501738537@nixpkgs.nixlore.dev>
In-Reply-To: <63042@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#issuecomment-501738537
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a reason not to include all the tools by default?
> 
> Only that there are 99 of them, with varying degree of maintenance. Tools are not loaded by default, so even if the quality may vary from tool to tool they shouldn't cause any problems unless a user have a custom tool with the same name.

I've counted 103 and they occupy about 510 Kb. The numbers should not matter too much as they are not loaded at all times. This is a long list of names though, I'm not entirely sure we want to maintain it.

Also it needs to be pointed out that the current state of PR is *not* a no-op because it removes "compat15" tool that is supposed to be included by default:
https://gitlab.com/ita1024/waf/blob/36898e12affcb9f9bc61a4056377b2bf40f4d2d7/wscript#L110-111

> One additional factor that would support all tools could be that if a custom waf is used, then a custom `wafHook` would also be needed which would be fine except I didn't manage to override attributes of `wafHook` so I had to go for a full copy into our overlay (this may simply be a lack of expertise on my part).

Looking at the definition of `wafHook` I could not immediately see the way to override `waf` without overriding `waf` globally. I guess we could wrap `wafHook` implementation with `callPackage` so that we would be able do `wafHook.override { waf = mywaf; }`.

> If the consensus is to include them all I'd be happy to update the PR. In this case, would it still be ok if I provide the default list of all extra tools in `withTools`?

Yes, that would be fine.
