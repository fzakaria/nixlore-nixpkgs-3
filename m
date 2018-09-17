From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 04:18:14 +0000
Message-ID: <46768.c421887284@nixpkgs.nixlore.dev>
In-Reply-To: <46768@nixpkgs.nixlore.dev>
References: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768#issuecomment-421887284
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm maybe that's it; there's nothing strictly _wrong_ with the current situation, it just feels frustrating to watch three LLVMs go by as I wait, each taking 2 hours 😄

I'm guessing that once we upgrade the default LLVM to 6, mesa itself won't need to build a new one, and then it looks like the valgrind lock might be accidental? @periklis added it in https://github.com/NixOS/nixpkgs/commit/7c980f5e9c2c9c6bc58a5bdbe4009458a38d9e84 apparently to support `dsymutil`, which is now in pretty much all recent LLVM releases. I'll take that out and see if it works.
