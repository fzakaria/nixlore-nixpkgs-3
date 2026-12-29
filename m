From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Tue, 29 Dec 2026 00:36:53 +0000
Message-ID: <602306.c8169349183@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-8169349183
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I tried this out of curiosity, I found that P-521 had >2.5x signs/sec and >1.2x verifies/sec compared to P-384 :p (no clue why, I'm probably an outlier)

Huh, interesting. P-384 is faster on OpenSSL 3.6.5 here (x86_64, NixOS). It got its own fast path in https://github.com/openssl/openssl/pull/21471.
