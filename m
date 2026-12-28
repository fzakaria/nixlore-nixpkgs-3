From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 28 Dec 2026 23:07:20 +0000
Message-ID: <602306.c8167283159@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-8167283159
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228230720.cD0owJsJJAJuvU8qHgK3BvfcB9Ho5s0XU2rxCTyC_NE@z>

> However, that's no longer true:

I think it's still in the air. To my understanding the Anthropic result doesn't explain why those seeds were picked, just that they were timestamps (in fact it shows the P-256 and P-224 runs passed over valid curves before reaching the published ones). But it seems to have restored trust for enough people that the ecosystem is converging on p384 anyway

> P-521 is rarely used in practice, slower

When I tried this out of curiosity, I found that P-521 had >2.5x signs/sec and >1.2x verifies/sec compared to P-384 :p (no clue why, I'm probably an outlier)

+1 for p384 and mldsa87-p384, though
