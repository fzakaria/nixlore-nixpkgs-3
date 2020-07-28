From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Tue, 28 Jul 2020 21:04:14 +0000
Message-ID: <79877.c665281821@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-665281821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch It's unfortunately not that simple, because in the current code, no Nix builtin that would know the scope of supported arguments is called. I think it might be possible if we introduce a `builtins.callFunctionIntersectingArgs f pkgs` which would behave like `f (builtins.intersectAttrs (builtins.functionArgs f) pkgs)`, but could support a better error message.
