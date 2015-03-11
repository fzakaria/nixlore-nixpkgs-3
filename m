From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building cabal-install fails with "duplicate symbols" error
Date: Wed, 11 Mar 2015 13:13:21 +0000
Message-ID: <6741.c78259925@nixpkgs.nixlore.dev>
In-Reply-To: <6741@nixpkgs.nixlore.dev>
References: <6741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6741#issuecomment-78259925
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, that codes uses `inline` incorrectly. If the keyword is supposed to suppress the generation of a linker symbol, then `static` (or even `static inline`) would be the right choice. In C++ code, the `inline` keyword would have the effect of generating a weak symbol that doesn't cause duplicate definitions, but in C that is not the case, as far as I know. (In fact, I don't believe that C even had  `inline` at all prior to C99.)
