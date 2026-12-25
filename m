From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc9103DebianBinary: init
Date: Fri, 25 Dec 2026 23:32:34 +0000
Message-ID: <607234.c8079109984@nixpkgs.nixlore.dev>
In-Reply-To: <607234@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234#issuecomment-8079109984
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225233234.YInuTjTgVQa9yhFuH1M362R9PkleUb2ywNYJUEcaBCQ@z>

Looks like this needs a few updates (for example, 18 -> 21 on loongarch64-linux, at least):

https://github.com/NixOS/nixpkgs/blob/b8956a0a2daa7cd651bf8ebb4eed39e1e63857a1/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix#L273-L280

However, `/nix/store/q1bz6sk1gg8g16rwrnlrphz3l1m9lv3n-ghc-debian-binary-9.10.3/bin/ghc` segfaults on my loongarch64-linux machine, and I have no idea why. I'll probably have a look when I get back from holidays...

(EDIT: I've pushed a commit, and `haskell.compiler.ghc9103DebianBinary` now builds. It seems I still messed up the settings, as the clock package fails to build. Still investigating...)

(EDIT: `ghc` now builds with the updated commit.)
