From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How should we build packages with clang and OpenMP?
Date: Wed, 12 Feb 2020 00:35:50 +0000
Message-ID: <79818.c584945256@nixpkgs.nixlore.dev>
In-Reply-To: <79818@nixpkgs.nixlore.dev>
References: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818#issuecomment-584945256
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another important point is:

Some packages auto-detect OpenMP support in their build system.

WIth the current setup, those just disable it for clang if `openmp` is not given in the `buildInputs`, thus making those packages run much slower than when using GCC (because multithreading is not used).
