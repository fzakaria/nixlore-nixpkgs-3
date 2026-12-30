From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp: 3.4.7 -> 3.4.18
Date: Wed, 30 Dec 2026 18:41:17 +0000
Message-ID: <609134.c8230976650@nixpkgs.nixlore.dev>
In-Reply-To: <609134@nixpkgs.nixlore.dev>
References: <609134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609134#issuecomment-8230976650
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attilaolah thanks, looks like the 421/403 guard itself passed and the SSE session had already dropped before the second POST (`sse.py:267`). `test_sse_host_origin_protection.py` is new in 3.4.18 and my darwin runner couldn't acquire a host to repro it. since this PR is already merged, disabling `test_rejects_unlisted_host_or_origin_for_open_session` on darwin in a follow-up PR (and filing upstream) is probably the cleanest move for now.
