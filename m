From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox 65
Date: Tue, 29 Jan 2019 22:48:11 +0000
Message-ID: <54504.c458738655@nixpkgs.nixlore.dev>
In-Reply-To: <54504@nixpkgs.nixlore.dev>
References: <54504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54504#issuecomment-458738655
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the unstable/master case I hesitate with staging since it could take a while until that hits. There are commonly bigger mass-rebuilds on `staging` that might not turn out well. Last year we had the case of a few weeks for a requirement to bump FireFox. That feels wrong.

The idea to "split" it could work. At the same time one could argue that using the bundled nss would work just as well for that case. Why even bother packaging the dependencies then?

I am mostly worried about darwin and aarch64 rebuild speeds. We should not waste days(?) of recompiling everything that happend on a staging branch just because amd64 is sufficiently fast right now.

For the case of stable branches (e.g. 18.09) I do not hesitate to put it into staging there since those are very low noise and (usually) do not carry other high(er) risk changes that could delay the whole process.
