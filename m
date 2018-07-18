From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/ghc gmp
Date: Wed, 18 Jul 2018 08:05:38 +0000
Message-ID: <43711.c405846136@nixpkgs.nixlore.dev>
In-Reply-To: <43711@nixpkgs.nixlore.dev>
References: <43711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43711#issuecomment-405846136
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've only tested this with a mingw cross compiler. That is, I built the full ghc on the host:macOS, and a cross compiler:macOS -> mingw.

GHC needs one integer library be it integer-simple or integer-gmp.
When providing the GMP library, it needs to be the target one (as @Ericson2314 pointed out, `targetPackages` is essentially `id` when build == host == target).

GHC also has an`--in-tree-gmp` option, which is usually the fallback if no GMP library is found.
