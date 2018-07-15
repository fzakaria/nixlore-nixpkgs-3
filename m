From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Sun, 15 Jul 2018 13:29:42 +0000
Message-ID: <43559.c405092200@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405092200
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar sure. But why put them in there in the first place? Any haskell tooling will go through the package-db, and pull the proper LD flags anyway. Why have nix provide LD flags what are useless?

E.g. why inject `<pkg>/lib`, when you actually want `<pkg>/lib/$ghc` anyway?

Don't get me wrong. Automatically injecting `$out/lib` is often the right thing to do, when libraries are put into `$out/lib`. But Haskell does for better or worse not really follow that approach, and expects the package-db to be the canonical source for path information.
