From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc has a hidden run-time dependency on binutils
Date: Fri, 05 Jun 2015 18:42:28 +0000
Message-ID: <8192.c109392656@nixpkgs.nixlore.dev>
In-Reply-To: <8192@nixpkgs.nixlore.dev>
References: <8192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8192#issuecomment-109392656
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure it's that easy. Cabal searches for tools like `ar` during the configure phase. I'm not sure what it does with those paths, really, but chances are that wrapping `ghc` is not good enough to guarantee a working build.
