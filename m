From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Wed, 15 Nov 2017 12:17:08 +0000
Message-ID: <31674.c344575485@nixpkgs.nixlore.dev>
In-Reply-To: <31674@nixpkgs.nixlore.dev>
References: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674#issuecomment-344575485
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I frequently use user-installed Cabal libraries in my working environment, especially those installed by `new-build` and friends, so I'd be very upset if `ghc` would just stop supporting them. Generally speaking, it strikes me as a bad idea to modify the documented behavior of general-purpose tools like `ghc` in a substantial way, because this is going against people's expectations. I don't want a ghc installed by Nix to behave substantially different from one installed by Stack (or whatever). IMHO, the proper solution is to educate ghc users about their compilers'  package management. Nix can't help them if they don't understand what they are doing.
