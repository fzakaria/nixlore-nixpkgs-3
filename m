From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Sat, 21 Jul 2018 15:05:48 +0000
Message-ID: <43849.c406802542@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-406802542
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, you really need to use `overrideScope` in a case such as this one to make sure the override applies to all build inputs of hsyslog, too

@peti This is a great idea, I didn't know about `overrideScope`.

It looks like just the tool I want which could simplify what I'm doing.

But I found this tangential issue:

For 1 package (`darcs`) `overrideScope` seems to have the weird side effect that it resets a lot of `overrides` that I'm doing for native dependencies like curl.

See https://github.com/nh2/static-haskell-nix/commit/52416d2d443b875668354ae02c2ce96439568cd2

Do you understand what's going on there?

This is currently stopping me from using `overrideScope`.
