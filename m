From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Sat, 25 Nov 2017 02:53:34 +0000
Message-ID: <24237.c346914737@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-346914737
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 I'm having the same issue building a Haskell program. Despite adding CoreFoundation to `buildInputs` in the Nix expression and `frameworks` in the cabal file, I can only link the executable if I add `-F/System/Library/Frameworks`. @copumpkin has any progress been made here? Perhaps there's a package under `darwin` somewhere that at least captures this impurity?
