From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install haskellPackages.greenclip, compilation error.
Date: Tue, 17 Jul 2018 19:17:36 +0000
Message-ID: <43684.c405697064@nixpkgs.nixlore.dev>
In-Reply-To: <43684@nixpkgs.nixlore.dev>
References: <43684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43684#issuecomment-405697064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently classy-prelude (https://hackage.haskell.org/package/classy-prelude) reexports UnliftIO, which apparently has its own timeout function: https://hackage.haskell.org/package/unliftio-0.2.4.0/docs/UnliftIO-Timeout.html

The fix is to override it to use a pinned classy-prelude at 1.3.1, which I don't know how to do (Ping @peti)

If you really wanna get it working, you can use an older nixpkgs version, specifically e4d49bcabc8389c34d43f6d4f6bde4be3b5d6ba3 will work
