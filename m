From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 21:32:47 +0000
Message-ID: <87546.c628257477@nixpkgs.nixlore.dev>
In-Reply-To: <87546@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#issuecomment-628257477
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: AVX seems to have been introduced in Intel CPUs with Sandy Bridge in 2011, and then later by AMD the same year. I suspect all current (and recent) laptops support AVX just fine...

To me, I feel it'd normally make sense to err on the side of "default to false" with flags like this to prioritise wider support by default--2011 isn't *that* long ago. The thing that makes me hesitate a bit is how J as a language is kind of specialised toward heavy array processing, and fits the niche where you want to make good use of SIMD extensions when possible.
