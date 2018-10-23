From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 20:59:09 +0000
Message-ID: <48843.c432417297@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432417297
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we add `enableParallelBuilding = true` for all packages if it doesn't seem to cause problems?

Yes. It's not the default because some packages break with this, but otherwise it's good practice to add it (after testing) and benefit from faster builds :)

Regarding `rng-tools` configure flags I think your defaults are sane as is (RDRAND with libgcrypt enabled / NIST beacon and jitter entropy on-demand only). I was mostly curious. :cat2:
