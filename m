From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Multi-package development environments
Date: Sun, 24 Jul 2016 06:14:05 +0000
Message-ID: <10902.c234760156@nixpkgs.nixlore.dev>
In-Reply-To: <10902@nixpkgs.nixlore.dev>
References: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902#issuecomment-234760156
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch mm the key phrase here is _work on_. One thing that `stack repl` (but not `cabal repl`, last I checked) can do is more than one package's source at a time, so multiple packages can be simultaneously developed.

Let's assume in your example that `pkg1` depends on `pkg2`. If one edits both packages and then loads a shell for `pkg2`, `pkg1` will be rebuilt. I want a way to make a shell for _both_ packages, such only dependencies which rely on neither are built by nix. Then it's up to `stack repl` or `cabal repl` to build everything else depending on any of the packages being edited.
