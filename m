From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [ghc] fix dylib load command limits
Date: Mon, 21 May 2018 11:35:20 +0000
Message-ID: <40877.c390629628@nixpkgs.nixlore.dev>
In-Reply-To: <40877@nixpkgs.nixlore.dev>
References: <40877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40877#issuecomment-390629628
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after reconsidering what I just wrote, I did drop `OSiOS` and `-drop_dead`. The reasoning is the following, for iOS, you are very unlikely to use GHC prior to 8.4 with any substantial success anyway. Also the whole dynamic issue doesn't come up with stage1 compilers usually as they are built using the internal static linker and I don't think they even built dynamic libs by default.

Also `-dead_strip` can be bolted on as we used to do prior to the linker hack, so we might not need to force it in GHC.
