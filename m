From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap: enable https for bootstrap curl using wolfssl
Date: Fri, 04 Mar 2016 12:05:00 +0000
Message-ID: <11287.c192255717@nixpkgs.nixlore.dev>
In-Reply-To: <11287@nixpkgs.nixlore.dev>
References: <11287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11287#issuecomment-192255717
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking forward to seeing the improved fetchurl!

For history's sake, just noting here that upstream curl has been patched in the mean time to compile against a vanilla version of wolfssl, that is without SSLv3 support and in fact also without get_peer_certificate:

https://github.com/curl/curl/commit/1ff3a07be9b875155b0076a91a0b8f5c5fd22067#diff-d7cd75d19525a9177c7b19826b3cb84a

https://github.com/curl/curl/commit/151da51404b46e011bfd0466af5d31af4cb33721#diff-d7cd75d19525a9177c7b19826b3cb84a

That will make it easier to use curl with wolfssl if ever desired in the future.
