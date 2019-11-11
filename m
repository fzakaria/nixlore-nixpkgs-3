From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix ghc-paths-nix-ghcjs.patch
Date: Mon, 11 Nov 2019 11:01:32 +0000
Message-ID: <73170.c552396813@nixpkgs.nixlore.dev>
In-Reply-To: <73170@nixpkgs.nixlore.dev>
References: <73170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73170#issuecomment-552396813
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout thanks for looking at the PR.
Yes, `nix-build -A haskell.packages.ghcjs.ghc-paths` was exactly my test for this patch.
(should have added it to the description..)

I'm not very familiar the `ghcjs` either. I was trying to build a small `ghcjs` demo app which broke at the `ghc-paths` library and with this PR I got the build running past that point and build another thirty or so packages (before failing at something else, where I gave up).
This is the relevant PR that broke the patch and which this PR is based on:
https://github.com/simonmar/ghc-paths/commit/6497ecc2943c01b159a710eda12069015de7b1df
