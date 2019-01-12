From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: Wait for shell for twice as long (10m)
Date: Sat, 12 Jan 2019 15:46:42 +0000
Message-ID: <53828.c453757573@nixpkgs.nixlore.dev>
In-Reply-To: <53828@nixpkgs.nixlore.dev>
References: <53828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53828#issuecomment-453757573
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well… I'd say let's try (and backport to 18.09 which has also been blocked for ~5 days). The failures appear to be quite localized to `packet-epyc-1` too (though not exclusively on it, saw one on `lucifer` too), so it may be something that only happens when lots of jobs are running in parallel.

Anyway, the only other option I can see (if it's not just slow to connect) is that it's blocking before connection, which should be easier to reproduce locally than a timeout, so…
