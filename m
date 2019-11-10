From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ghc-paths-nix-ghcjs.patch
Date: Sun, 10 Nov 2019 23:22:20 +0000
Message-ID: <73170.c552246032@nixpkgs.nixlore.dev>
In-Reply-To: <73170@nixpkgs.nixlore.dev>
References: <73170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73170#issuecomment-552246032
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcFontaine thanks for this PR.

I'm not super familiar with the ghcjs infrastructure in nixpkgs.  How do you recommend I test this?

Is doing something like `nix-build -A haskell.packages.ghcjs.ghc-paths` sufficient?  I just did this on my machine, and I've confirmed that with the current `master`, ghc-paths can't build because the patch doesn't apply, but with this PR, it does build.

@GrahamcOfBorg build haskell.packages.ghcjs.ghc-paths
