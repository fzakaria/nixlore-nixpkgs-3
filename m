From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waf: Added support for optional extra tools
Date: Thu, 13 Jun 2019 15:25:47 +0000
Message-ID: <63042.c501751708@nixpkgs.nixlore.dev>
In-Reply-To: <63042@nixpkgs.nixlore.dev>
References: <63042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63042#issuecomment-501751708
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This is a long list of names though, I'm not entirely sure we want to maintain it.

Agreed. And I wouldn't be able to propose a subset of tools to include either (I only know of the ones we use).

> Also it needs to be pointed out that the current state of PR is not a no-op because it removes "compat15" tool that is supposed to be included by default...

Thanks, I also just realized this. I've updated the commit to fix this.

> Looking at the definition of wafHook I could not immediately see the way to override waf without overriding waf globally. I guess we could wrap wafHook implementation with callPackage so that we would be able do wafHook.override { waf = mywaf; }.

That would be nice. Is it that straightforward? (I haven't dug into what `makeSetupHook` does)


Bottom line: Do we want add and maintain the list of extras?
