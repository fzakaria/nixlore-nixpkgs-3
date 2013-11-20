From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Propagate cabal dependencies to user env
Date: Wed, 20 Nov 2013 21:04:03 +0000
Message-ID: <1240.c28930778@nixpkgs.nixlore.dev>
In-Reply-To: <1240@nixpkgs.nixlore.dev>
References: <1240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1240#issuecomment-28930778
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I now also tested `ghcWithPackages`. I tested the following cases:

I have xmonad and xmonad-contrib installed in systemPackages. Now:
- Using ghcPlain: I cannot import xmonad nor xmonad-contrib (modules are not visible)
- Using `ghcWithPackages`: I can only see modules from xmonad
- Using `ghc`: I can see both package's modules
