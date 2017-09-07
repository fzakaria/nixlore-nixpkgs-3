From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Thu, 07 Sep 2017 10:36:07 +0000
Message-ID: <29011.c327761910@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-327761910
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti technically - yes. But in practice, just downloading 300 files is an overhead. With static linking you can optimize dead code elimination pretty far, going above the bar of dynamic linking that has to include all symbols.

The executables in Haskell end up being quite small - around 10MB up to 30MB.

I could prepare some numbers to compare.
