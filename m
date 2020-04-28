From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Tue, 28 Apr 2020 23:39:19 +0000
Message-ID: <85950.c620909924@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-620909924
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You _shouldn't_ have to - unless for some reason you need to _also_ call the unwrapped `clang` during a build process. Otherwise the correctly wrapped `afl-clang-fast` will do everything you need clang to do, and its' wrapper's reference to our special clang will get picked up by nix as a runtime dependency - it just won't get injected into the target's `PATH` etc. (which TBH I think would just be confusing and a bit of a footgun)

It's certainly worked for me in quite heavy use for most of a year now.

It's helped by the fact that `clang` is near 100% interchangeable with `gcc` and its tools on linux (doesn't need its own linker etc., GNU tools are quite happy with its output)
