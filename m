From: "nfrisby" <nfrisby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests for Haskell package fail with linker errors
Date: Thu, 09 Apr 2020 15:58:11 +0000
Message-ID: <67032.c611607004@nixpkgs.nixlore.dev>
In-Reply-To: <67032@nixpkgs.nixlore.dev>
References: <67032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67032#issuecomment-611607004
X-GitHub-Login: nfrisby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @turboMaCk @idontgetoutmuch input-output-hk/haskell.nix#537 seems related to the same thing. https://github.com/input-output-hk/haskell.nix/issues/537#issuecomment-611322396 in particular discusses the fundamental issue and lists another solution. It's specific to the `haskell.nix` framework, but can be adapted I think: override `liblapack` to generate shared objects so that its dependency on `gfortran` is revealed to Nix. Thanks again @angerman
