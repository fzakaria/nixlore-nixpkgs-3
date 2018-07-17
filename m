From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 09:06:10 +0000
Message-ID: <43498.c405513293@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405513293
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sol,

> This is a cabal-install bug, not a bug in any package specifications.

I understand your point of view. Mine is different, though. cabal-install is merely catching up with features that many package managers have had for a long time. The dependency "make the hspec library available in the current environment" is not the same as "make the hspec library and all its executables and all the libraries and executables it depends on available in the current environment". It was a mistake to assume that expressing the former will accomplish the latter, and this assumption has been false for Nix and rpm and many other tools for years, really, and now it's false for cabal-install, too.

 > Executables of dependencies are on the PATH by design. This was implemented by @23Skidoo for the specific purpose of bringing build tools into scope.

Okay, but that was in 2012. Apparently, the perception these days is that dependencies on build-tools should be expressed *explicitly*, not implicitly.


 > Don't get me wrong, I'm not saying that breaking changes to the .cabal spec itself are a absolute no-go, but they should be done with caution and a deprecation cycle. This did not happen here.

To be fair, this issue has existed for a long time and you have been aware of it for a long time. You just chose to ignore it: https://github.com/sol/markdown-unlit/issues/1#issuecomment-233284697.


 > stack chose not to follow cabal-installs's way of re-interpreting the .cabal spec. Would that also be an option for Nix?

Yes, we can do that as a workaround. Please note that the underlying problem is not going to go away, though. Your dependency specifications are inaccurate and the problems this causes will not get better in the future -- they'll get worse.
