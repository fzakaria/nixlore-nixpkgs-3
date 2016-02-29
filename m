From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Mon, 29 Feb 2016 17:46:46 +0000
Message-ID: <8962.c190306820@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-190306820
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, now `gcc != gcc49`. But nothing uses `gcc49` so it's not a problem.

Perhaps this issue could be fixed by setting `libiconv = stdenv`? Since (g)libc is included in stdenv, and `stdenv` acts as a no-op in `buildInputs`.
