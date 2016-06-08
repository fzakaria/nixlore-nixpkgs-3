From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Malformed symbol table linking libiconv-osx
Date: Wed, 08 Jun 2016 18:49:21 +0000
Message-ID: <15335.c224690623@nixpkgs.nixlore.dev>
In-Reply-To: <15335@nixpkgs.nixlore.dev>
References: <15335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15335#issuecomment-224690623
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a gcc/clang issue. In a `--pure` shell, `configure` complains about needing `gcc`. If you run `cabal install old-time --with-gcc=clang` (whether `--pure` or not), then it works.
