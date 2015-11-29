From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package helm-0.7.1 fails to build in NixOS
Date: Sun, 29 Nov 2015 14:37:25 +0000
Message-ID: <11345.c160419680@nixpkgs.nixlore.dev>
In-Reply-To: <11345@nixpkgs.nixlore.dev>
References: <11345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11345#issuecomment-160419680
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot build `helm` in Nixpkgs, because the package required on old versions of its dependencies that we don't provide: http://packdeps.haskellers.com/feed?needle=helm. Generally speaking, it seems like this package has never been ported to ghc 7.10.x. You might have more luck building it with an older compiler, but this is a problem that should be reported upstream, IMHO.
