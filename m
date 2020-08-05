From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cc-wrapper: -nostdlib doessn't mean not C++
Date: Wed, 05 Aug 2020 06:02:01 +0000
Message-ID: <85513.c668998017@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513#issuecomment-668998017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great, thanks for checking! I think that means this PR is correct, do you?

I don't think it is a complete fix for it. Since the wrapper adds `NIX_CXXSTDLIB_LINK` to `NIX_CFLAGS_LINK` it would still link those libraries since they have been passed manually from the compilers point of view. Therefore I would say we need a dedicated variable set that will not add those linker flags while still having c++ header in the search path.
