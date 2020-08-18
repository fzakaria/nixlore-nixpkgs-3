From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Tue, 18 Aug 2020 06:58:04 +0000
Message-ID: <73345.c675294009@nixpkgs.nixlore.dev>
In-Reply-To: <73345@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#issuecomment-675294009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I retried it and find the reason. The wrap is always worked under bash, it is not a problem. The one is caused by glibc and libc++ is more important.
> 
> `buildcpath` can work in a bash shell by `nix-shell -p bash`, but it cannot work in zsh.
> 
> `$1`(`${NIX_CFLAGS_COMPILE}`) is splitted by space in bash, but not in zsh. So the `case` can match `-isystem` in bash not in zsh.

In our wrapper it should be always bash. So that should be not a problem.
