From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Sun, 26 Apr 2020 09:27:45 +0000
Message-ID: <85136.c619517071@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-619517071
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue referenced in this pull request affects me as well, and I can confirm that this pull request fixes the issue. Also it looks to be exactly the proper way to fix it. Thank you for your work, @xaverdh!

While we are at it, we could think about adding a further runtime dependency: namely ghc itself. If ghc is not in the path, cabal immediately aborts with a message like:

    $ cabal new-build
    cabal: The program 'ghc' version >=7.0.1 is required but it could not be
found.

Of course not many people use cabal without having ghc in scope. But some might: People who don't know much about Haskell but still want to try some Haskell program and are following some README instructions telling them to "just run `cabal new-build`".
