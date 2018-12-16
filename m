From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Introduce DWARF-enabled Haskell package set
Date: Sun, 16 Dec 2018 01:18:02 +0000
Message-ID: <51987.c447610140@nixpkgs.nixlore.dev>
In-Reply-To: <51987@nixpkgs.nixlore.dev>
References: <51987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51987#issuecomment-447610140
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `{ configureFlags = (xs.configureFlags or "") + "--ghc-options=-g --disable-executable-stripping --disable-library-stripping"; }`

I think that needs an extra space, like `+ " --ghc-options=..."`, otherwise it may append directly to the last word in `xs.configureFlags`.
