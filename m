From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 01 May 2022 09:20:08 +0000
Message-ID: <61575.c1114182025@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-1114182025
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be necessary if we need to dynamically load system libraries. It seems that the linker the GHC RTS ships can only load static archives of Haskell libraries, not arbitrary libraries. This means that we can't use the GMP backend for `ghc-bignum` at the moment because that would require loading GMP in TemplateHaskell.
