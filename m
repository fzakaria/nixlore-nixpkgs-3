From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchGoModules: Add GOPRIVATE impureEnv support
Date: Wed, 16 Dec 2026 20:08:13 +0000
Message-ID: <603089.r6379386056@nixpkgs.nixlore.dev>
In-Reply-To: <603089@nixpkgs.nixlore.dev>
References: <603089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603089#pullrequestreview-6379386056
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a great understanding of how these environment variables are typically used, so I'm not necessary opposed to this. But based on reading the docs, it seems like the major goal of this is preventing information leakage about private modules that won't be cached by the module proxy. If that is the case, do we necessarily think it makes sense to inherit that from an impure environment variable rather than have it be set explicitly inside the derivation? The latter would seem to uphold that goal better.
