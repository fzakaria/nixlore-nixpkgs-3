From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: integer-simple 0.1.1.1 fails to build under GHC 7.10.3
Date: Thu, 26 May 2016 19:48:08 +0000
Message-ID: <15725.c221974849@nixpkgs.nixlore.dev>
In-Reply-To: <15725@nixpkgs.nixlore.dev>
References: <15725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15725#issuecomment-221974849
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After som further investigation it seems like this became an issue because it was a dependency for old versions of Text (1.2.1.x and below) by default. All the modern package sets (that get checked by Hydra) have Text 1.2.2.x, and thus aren't affected. So for me it seems like I got lucky and an upgrade to a newer LTS Haskell fixed it.
