From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 12:30:22 +0000
Message-ID: <85136.c620575083@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-620575083
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti so you are saying that using the same cabal version with multiple `ghc` versions works, but `binutils` / `gcc` has to somehow match? Is this documented somewhere?

I guess instead of prefixing we could also suffix the `nixpkgs binutils` to `PATH`. This would allow cabal-install on e.g. `NixOS` to work out of the box while also hopefully not changing anything for users on other setups (because they will have all `binutils tools` in `PATH` anyway, taking precedence over `nixpkgs binutils`). 
The cost of this impurity is obviously that things might silently break if they don't have `binutils` stuff installed on their system and there is some incompatibility of course.
