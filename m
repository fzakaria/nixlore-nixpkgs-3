From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: 0.3.9 -> 0.3.10
Date: Thu, 30 Jul 2015 19:40:56 +0000
Message-ID: <9007.c126451274@nixpkgs.nixlore.dev>
In-Reply-To: <9007@nixpkgs.nixlore.dev>
References: <9007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9007#issuecomment-126451274
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that too. Patching `numbers.jl` is easy. Then I hit next failing test.

IIRC, it’s `ishermitian(A'A)` in `arrayops.jl`. I’m not sure it has been patched upstream (it seems unclear what this function is supposed to do wrt numerical inaccuracy).

If this test is dropped, then the next failing one is in `reduce.jl`, also patched upstream.

After this one is fixed, next one is in `random.jl`.

There I realize all of this was pointless.
