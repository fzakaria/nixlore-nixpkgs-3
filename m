From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: cross-compilation adds native bash to the closure
Date: Thu, 27 Feb 2020 01:05:34 +0000
Message-ID: <81153.c591723954@nixpkgs.nixlore.dev>
In-Reply-To: <81153@nixpkgs.nixlore.dev>
References: <81153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81153#issuecomment-591723954
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the quick solution isn't a postUnpack hook that uses `substitute --substForVar` on `corepkgs/config.nix.in` to substitute in bash, coreutils, &c.

Further out, config.nix in nix HEAD no longer has paths in it, so this issue should go away. (It won't cross-compile to armv7l right now because rust throws a linker error when trying to build a cross-compile, but that's a separate issue).
