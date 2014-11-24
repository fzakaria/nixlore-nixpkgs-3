From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 01:27:09 +0000
Message-ID: <5099.c64144203@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64144203
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing my experiment, some packages (e.g. `doctest`) fail to build because they depend both transitively on `ghc` (and so older `transformers`) and new `transformers`. It would be better maybe if propagated dependencies would "shadow" package ones -- this should ensure that the package could at least build. This would bring another problem of searching "what is forcing this old version on me again", which would be, as I imagine, not trivial. For now I'm trying to set needed version explicitly for the package in hopes that it is needed only for some executable, not for one of my library dependencies.
