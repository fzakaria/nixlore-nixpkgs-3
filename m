From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix meta.tests system
Date: Sun, 11 Nov 2018 14:43:14 +0000
Message-ID: <50233.c437675666@nixpkgs.nixlore.dev>
In-Reply-To: <50233@nixpkgs.nixlore.dev>
References: <50233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-437675666
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau The `meta -> passthru` is not that urgent: currently the `meta.tests` lines are commented-out. Also, this is fixing the issues @Ericson2314 mentioned, and I don't think we'd have merged the initial PR if we had known them?

Then I must say I'm currently basically thinking “well, this already 3 months, can wait 1 more”, though I'm aware this will merge-conflict as soon as someone adds a test.

Anyway, I can split the “drop meta.needsVMSupport” and “rename to passthru.tests” commits in a separate PR if you'd rather, I was just thinking it'd be better to have nothing than a broken setup, in part because it encourages people to actually review it instead of thinking something along the lines of “well, it works good enough, there are more pressing PRs” :)

BTW let's check whether it actually works with ofborg.

@GrahamcOfBorg build opensmtpd.tests
