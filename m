From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Thu, 28 Sep 2017 22:57:26 +0000
Message-ID: <29877.c332986197@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-332986197
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be relevant, but @LnL7 made a `gccStdenv`, if one wants to use `gcc` on Darwin. Agreed that while this situation should ideally be solved, it's easy and correct to just avoid it in practice.

Long term, @LnL7 and I also talked about having a `stdenv.cc.libcxx`. Then wrapped clang, and wrapped clang alone, could always be pass a `-stdlib` to that, solving this problem completely.
