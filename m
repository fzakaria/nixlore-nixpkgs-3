From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] First attempt at fixing haskell packages collision issues with native ghc packages.
Date: Thu, 20 Nov 2014 13:08:37 +0000
Message-ID: <5060.c63804965@nixpkgs.nixlore.dev>
In-Reply-To: <5060@nixpkgs.nixlore.dev>
References: <5060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5060#issuecomment-63804965
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify, `ghcWithPackageOld` is not a functional solution for programs or libraries that make use of `hint` or ghc api to interpret haskell code which depends on same packages as ghc built-ins (or even haskellPlatform built-in -> see below). Filer of the #395 issue may have had the exact same problem and as such, should not have been closed based on given argument. 

Maybe issues such as #1438 could be resolved as well using a similar strategy: _haskellPlatform_ listing its built-in package and ghcWithPackages looking if it is passed the _haskellPlatform_ package as argument, if so, simply filter out packages already provided by the platform (same version, same name).
