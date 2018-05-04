From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Fri, 04 May 2018 19:01:43 +0000
Message-ID: <39646.c386701703@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386701703
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin No it doesn't solve it, but it's a step in the right direction. IIRC, cabal-install caches *external* packages on a per-component basis (if the Setup.hs is new enough), so this would at least align both our caching units for that. Your thing is a fine step too. I do want to get to pure per-module caching, but that will require GHC, Cabal, and Nix changes, oh my. Hopefully hnix can help (with prototyping and integrating).
