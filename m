From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 10 Apr 2018 08:53:12 +0000
Message-ID: <37908.c380024943@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-380024943
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is that the BLAKE2 implementation is the [SSE one](https://github.com/BLAKE2/BLAKE2/tree/master/sse/) which assumes at least SSE2, which isn't available on ARM. This shouldn't be too hard to fix but it should probably be done upstream. I've just disabled aarch64 for now.
