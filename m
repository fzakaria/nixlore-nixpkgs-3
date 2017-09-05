From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Tue, 05 Sep 2017 10:24:12 +0000
Message-ID: <27083.c327135441@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-327135441
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I follow this thread (actually, any thread that mentions "emacs") but I
still don't understand which semantics you want in the end.

* Do you want to have packages prefer deps from the same set when
  possible?

* Do you want another set of expressions like `melpaPackagesPreferSelf`
  that will do the above?

* Do you want the above, but only for some packages?

The latter can be done today with `emacs-packages.nix`. Just override
the package in question there and get happy. The second option will need
some boiler-plate, but should be easy enough to do. The first option
needs consensus.
