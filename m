From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: guard against an easy mistake
Date: Sun, 12 Aug 2018 14:46:51 +0000
Message-ID: <44928.c412347645@nixpkgs.nixlore.dev>
In-Reply-To: <44928@nixpkgs.nixlore.dev>
References: <44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44928#issuecomment-412347645
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to documentation, the standard autoconf macros `--disable-foo` and `--without-bar` are defined as equivalent to `--enable-foo=no` and `--with-bar=no`.

So `stdenv.lib.withFeatureAs wgetSupport "wget" "${wget}/bin/wget"` can become `--with-wget=${if wgetSupport then "${wget}/bin/wget" else "no"}`. Which has better grep-ability and (at least to me) less cognitional load. I'd get rid of these miniscule helpers.
