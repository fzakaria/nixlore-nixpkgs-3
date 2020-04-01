From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 23:27:08 +0000
Message-ID: <83909.c607538647@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607538647
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already mentioned in the RFC, I already implemented tooling to do this fully automatically, based on [hnix](https://github.com/haskell-nix/hnix) and with a test suite: https://github.com/Infinisil/nix-quote-urls.

This fully parses the Nix files and does replacement based on the AST node, not on strings. As such I'm very confident that it should work very well without false negative or positives, and I'd be in favor of using it instead. Since recently it also supports verification, which can be used by ofborg to check that no unquoted urls are used.
