From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inadyn: Fix build with Nettle 4.0
Date: Tue, 29 Dec 2026 15:06:41 +0000
Message-ID: <608860.r6546837954@nixpkgs.nixlore.dev>
In-Reply-To: <608860@nixpkgs.nixlore.dev>
References: <608860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608860#pullrequestreview-6546837954
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I only tested direct consumers of `nettle`, things that include nettle headers directly and only get nettle via gnutls propagation would have been significantly harder to test. Thus, this was missed.

Note the upstream https://github.com/troglobit/inadyn is archived since October 2025 and the package itself should probably be removed in the near future. That said, i am happy  to merge this fix for now, we can still remove later.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
