From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Fri, 07 Jul 2017 21:57:57 +0000
Message-ID: <27170.c313802898@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-313802898
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice the actual error here appears to be: "`ld: framework not found Cocoa`". I think https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-170625325 and the several comments before it should address your issue.

I found that from this section of the nixpkgs manual, which did not immediately seem like the right answer: http://nixos.org/nixpkgs/manual/#builds-on-darwin-fail-with-math.h-not-found

So I think there's more documentation that needs to be written for people using nixpkgs with Haskell on non-NixOS systems.
