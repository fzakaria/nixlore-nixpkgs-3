From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-parsec-ghc7.8.3-3.1.6-shared is broken on x86_64 GNU/Linux
Date: Wed, 17 Sep 2014 22:10:27 +0000
Message-ID: <4127.c55968056@nixpkgs.nixlore.dev>
In-Reply-To: <4127@nixpkgs.nixlore.dev>
References: <4127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4127#issuecomment-55968056
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The parsec package is a regular offender. Worse, `xmonad-extras` depends on it so if it breaks and you're using `xmonad-extras`, you're in for a pretty shit time.

One of the things pointed out on the list is building on multiple cores, would it be possible to just build Haskell packages (or at least this one which breaks constantly) on just one core?
