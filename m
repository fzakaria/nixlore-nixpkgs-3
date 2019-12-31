From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: use gcc7, remove build notification
Date: Tue, 31 Dec 2019 20:41:12 +0000
Message-ID: <76728.c569988086@nixpkgs.nixlore.dev>
In-Reply-To: <76728@nixpkgs.nixlore.dev>
References: <76728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76728#issuecomment-569988086
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me. But, is there some problem by compiling it with GCC 9?

Their instructions for compiling the codebase state:

> For Linux, you will need to use GCC (clang is not currently supported as a stable compiler), 7.* strongly recommended but other versions might work too
> GCC 9 has breaking changes which may not allow you to successfully build

It may be possible to compile it with GCC9, but it doesn't look like it's particularly endorsed by upstream. Since we have to stick to a known-good build setup to use the official branding, I think we should stick with GCC7.
