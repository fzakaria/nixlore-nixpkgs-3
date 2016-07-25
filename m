From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Mon, 25 Jul 2016 23:43:43 +0000
Message-ID: <8849.c235120130@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235120130
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure how to do proper cross-compiling on my linux system.
```
nix-build -E 'with import <nixpkgs> { system = "x86_64-darwin"; }; wine'
```
seems to build just fine, but it looks like that uses an `x86_64-linux` stdenv and then compiles to darwin somehow. @vcunat can I simulate a true darwin env from my machine?
