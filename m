From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Mon, 19 Jun 2017 12:02:24 +0000
Message-ID: <21200.c309419652@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-309419652
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll close this catch-all issue, summary:

- haskell packages might depend on packaging metadata, which can bring back the whole haskell closure (https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-308441063)
- dead stripping is the default on linux, on darwin we can't turn it on by default, but `justStaticExecutables` uses it for now to reduce the closure size (incl any unused packaging metadata information)
- multiple outputs will help reducing closure size on darwin: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-308439768
- haskell packages on darwin have 500MB in closure size due to OSXPrivateSDK https://github.com/NixOS/nixpkgs/issues/26710
