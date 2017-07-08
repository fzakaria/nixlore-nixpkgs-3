From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Sat, 08 Jul 2017 18:17:52 +0000
Message-ID: <27170.c313872666@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-313872666
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the caveat that I am neither an OS X user nor a nixpkgs expert, just a fellow nix user hoping to be helpful…

Does it work if you either: 1) add `pkgs` to your top-level function arguments on line 1, or 2) add `darwin` there and use `executableToolDepends = [ darwin.apple_sdk.frameworks.Cocoa ];` instead?
