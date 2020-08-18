From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: teach about nix's include path
Date: Tue, 18 Aug 2020 06:10:42 +0000
Message-ID: <73345.c675275277@nixpkgs.nixlore.dev>
In-Reply-To: <73345@nixpkgs.nixlore.dev>
References: <73345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73345#issuecomment-675275277
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you think changing the order of `CPATH` and libcpp_includes in the CPLUS_INCLUDE_PATH is feasible and would work?
> 
> I met the same problem recently. It is solved by changing the order of `CPATH` and libcpp_includes.
> 
> By the way, `buildcpath` seemed not to work for me, it also returns an empty string.
> 
> Would someone modify the wrap or make it working more genericly?

If it returns an empty string, you might be not in a nix-shell. Make sure that `NIX_CFLAGS_COMPILE` is not empty.
