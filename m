From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm: add the platform and helpful scripts
Date: Sat, 15 Aug 2015 17:35:16 +0000
Message-ID: <9233.c131403400@nixpkgs.nixlore.dev>
In-Reply-To: <9233@nixpkgs.nixlore.dev>
References: <9233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9233#issuecomment-131403400
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with my own hack to get the latest Elm stuff before I saw this. Your approach is much better (^_^). [My hack is here](https://github.com/doshitan/nixpkgs/commit/bc53238ece011ffbbd36dde13505f2dda453dfc0) if you want to take a look. I kept the Elm packages a part of haskellPackages, just providing versions that sourced from GitHub instead of Hackage.

My only suggestion for this pull request is that `elm-repl` requires both `elm-make` and `nodejs` to exist in it's `$PATH` in order for it to actually work. `elm-repl` has flags to point it at the specific compiler and interpreter binaries you want to use, but being in `$PATH` is good enough (it will look for `elm-make` and `node` or `nodejs` binaries to use by default). [I just used wrapProgram](https://github.com/doshitan/nixpkgs/commit/bc53238ece011ffbbd36dde13505f2dda453dfc0#diff-e8c82ff850fd2758c22d2ade45667b56R137).
