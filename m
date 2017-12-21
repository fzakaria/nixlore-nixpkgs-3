From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Thu, 21 Dec 2017 18:50:32 +0000
Message-ID: <29011.c353427889@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-353427889
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'd be in favor of making this change if we disable shared library builds at the same time, i.e. let's not build dynamic libraries at all if we're not going to use them for our own executables. Developer tools like `stack` and `cabal-install` don't use them by default either, so I suppose we can just drop them from the default configuration entirely.
