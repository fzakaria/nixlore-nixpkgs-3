From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intero-nix-shim: init at 0.1.0
Date: Wed, 12 Apr 2017 20:33:14 +0000
Message-ID: <24853.c293699086@nixpkgs.nixlore.dev>
In-Reply-To: <24853@nixpkgs.nixlore.dev>
References: <24853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24853#issuecomment-293699086
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been wondering about that, but finally decided to do:

https://github.com/michalrus/intero-nix-shim/blob/520c73fce1dee7bf0cc3fd007c636eda538b4d91/src/Main.hs#L30-L37

So `ghci` is `cabal repl`. Any other `exec` is run via `cabal exec` (including `ghc`, see below for command-line args parsing). There are two more commands needed, one returning project’s root dir, and another with its compilation targets.
