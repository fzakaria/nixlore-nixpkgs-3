From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Should we should run tests for `hspec`
Date: Tue, 07 Jul 2015 11:54:41 +0000
Message-ID: <8664.c119180490@nixpkgs.nixlore.dev>
In-Reply-To: <8664@nixpkgs.nixlore.dev>
References: <8664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8664#issuecomment-119180490
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the necessary changes in the `haskell-updates` branch. Thank you very much for the suggestion! The only risk I see with this kind of trickery is that we don't want `stringbuilder` ever to become a real dependency of the library, because then it will be propagated to users of the package and we might end up in a situation where builds have two seemingly identical versions of `stringbuilder` in path without a way to distinguish them.
