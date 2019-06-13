From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 06:34:04 +0000
Message-ID: <63042.c501568724@nixpkgs.nixlore.dev>
In-Reply-To: <63042@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#issuecomment-501568724
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason not to include all the tools by default?

Only that there are 99 of them, with varying degree of maintenance. Tools are not loaded by default, so even if the quality may vary from tool to tool they shouldn't cause any problems unless a user have a custom tool with the same name. 

One additional factor that would support all tools could be that if a custom waf is used, then a custom `wafHook` would also be needed which would be fine except I didn't manage to override attributes of `wafHook` so I had to go for a full copy into our overlay (this may simply be a lack of expertise on my part).

If the consensus is to include them all I'd be happy to update the PR. In this case, would it still be ok if I provide the default list of all extra tools in `withTools`?
