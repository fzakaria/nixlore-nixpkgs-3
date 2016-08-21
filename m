From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-auth-oauth2: fix build inputs for ghc7.10.x
Date: Sun, 21 Aug 2016 08:53:19 +0000
Message-ID: <17851.c241246179@nixpkgs.nixlore.dev>
In-Reply-To: <17851@nixpkgs.nixlore.dev>
References: <17851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17851#issuecomment-241246179
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like these are dependencies of the example project, that's why some of the dependencies are not included in the `testDepends`.
https://github.com/thoughtbot/yesod-auth-oauth2/blob/master/yesod-auth-oauth2.cabal#L57-L74

I'm not sure why ghc7.10.x enables the example, it's disabled by default. This might explain why ghc7103 seems to be missing dependencies while ghc801 works fine.
