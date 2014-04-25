From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-cabal-bounds: New expression
Date: Fri, 25 Apr 2014 10:26:11 +0000
Message-ID: <2311.c41378771@nixpkgs.nixlore.dev>
In-Reply-To: <2311@nixpkgs.nixlore.dev>
References: <2311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2311#issuecomment-41378771
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to depend on Cabal_1_18_1_3 because `cabal-bounds update` reads the `setup-config` file, whose format is dependent on the version of `Cabal`. This is also the reason why I patch the `setup-config` file of the tests in the `postPatch` hook.
