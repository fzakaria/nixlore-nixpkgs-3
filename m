From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-devhelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:51:17 +0000
Message-ID: <71593.c544754803@nixpkgs.nixlore.dev>
In-Reply-To: <71593@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593#issuecomment-544754803
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix resolves the dependency graph into a direct-acyclic graph, so there's no way to have cycles. It's a known issue: #63168

Yes. That would need some way of snapshotting the derivations before running the tests, building sphinx and then running the tests from the snapshots. The derivations should not be influences by the test results. The important thing is that postponing the tests needs to be triggered by a nix expression so that the derivation does not change. 

We should stop the off-topic discussions here.
