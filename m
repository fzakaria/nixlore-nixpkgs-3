From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Wed, 07 Nov 2018 19:32:21 +0000
Message-ID: <49557.c436749242@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436749242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it crashes in jemalloc for some reason. What I am surprised about is that I do not see any jemalloc dependencies in the homebrew build: https://github.com/Homebrew/homebrew-core/blob/76dbba870f4e74d76392d992d96bd044daf435a9/Formula/rust.rb

Their jemalloc also comes without a prefix: https://github.com/Homebrew/homebrew-core/blob/master/Formula/jemalloc.rb#L26

Do they use the system allocator on macos? I don't see any vendoring done by rust regarding jemalloc.

@alyssais do you know if they install a jemalloc by default in homebrew?
