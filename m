From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpfpm: add options
Date: Mon, 01 Jul 2019 11:06:49 +0000
Message-ID: <63962.c507219832@nixpkgs.nixlore.dev>
In-Reply-To: <63962@nixpkgs.nixlore.dev>
References: <63962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63962#issuecomment-507219832
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to highlight that there was an option to add configuration globally across all `php.ini` files that you removed in #63156:
```
(mkRemovedOptionModule [ "services" "phpfpm" "phpOptions" ] "Use services.phpfpm.pools.<name>.phpOptions instead.")
```
I'll state that this PR should not be merged, in my opinion, because it is based on a PR I'm planning to revert with 63931. Note that #63931 will reintroduce the ability to set `phpOptions` globally which is half of what this PR does.

As an aside @Izorkin what is your use case for using a tcp connection instead of a unix socket? I'm curious because one has much better performance than the other.
