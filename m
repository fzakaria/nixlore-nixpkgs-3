From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Wed, 22 Apr 2020 11:35:03 +0000
Message-ID: <85542.c617722526@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-617722526
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Things like this makes it really hard to maintain your own cross-compiling toolchain without a big build cluster.

I think it would be reasonable to have an option to use the bootstrap binaries (we’ll have to maintain that anyway for platforms not supported by mrustc).

But I also think Nixpkgs should be bootstrapped by default. Unless the bootstrap binaries are bit-for-bit reproducible, we cannot verify them any better than Mozilla’s. We shouldn’t have binaries anywhere they’re not absolutely necessary. Guix manages to bootstrap Rust from mrustc.
