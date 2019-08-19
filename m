From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Mon, 19 Aug 2019 22:34:16 +0000
Message-ID: <66796.c522779691@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522779691
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric

> Should we use the same string type for both array elements?

IMHO quotes around paths there would not hurt. (I would rather use more quotes than less in case Nix would eventually allow spaces in paths.)

Also, IMHO, a discussion of potentially superfluous quotation marks feels uncomfortably bikeshedding-ish.

@worldofpeace

> @oxij How about calling `anki` with `libsForQt5.callPackage` instead of `python3Packages`?
> You'd then have to use `python3Packages` directly in the expression, but you wouldn't have to use a passthru attribute in `pyqtwebengine`

Let's say `pyqtwebengine` needs some specific version of Qt (like, say, 5.6 or something) different from the default one (which it doesn't need now, but could need in the future). `anki` needs Qt environment matching that of `pyqtwebengine` it depends on.

Then, the simplest consistent way to satisfy this is to `passthru` the thing that produces the correct environment of `pyqtwebengine` from `pyqtwebengine` so that `anki` would just use it. Which I did here.

Another consistent way would be to call `anki` with `libsForQt5.callPackage` and then locally `.override` `pyqtwebengine` inside of that `anki` expression with the corresponding Qt attributes. (Which sounds similar to the thing you propose.) But this would just add another version of `pyqtwebengine` we will have to maintain and compile (since it could differ from the default one) without any practical benefit I can see.

Finally, another consistent way would be to `passthru` `libsForQt5.callPackage` used by `pyqtwebengine` instead of just `wrapQtAppsHook` and use that internally in `anki` expression to extract `wrapQtAppsHook`, but that would uber-ugly. I would rather not do that either until `anki` needs a lot, A LOT, of that `passthru` stuff.

So, can we merge this yet?
