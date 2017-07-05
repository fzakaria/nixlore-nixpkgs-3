From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 05 Jul 2017 22:13:06 +0000
Message-ID: <11698.c313241546@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-313241546
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that creating an executable with the `--gui` flag works fine. This flag is for graphical executables based on `gracket` instead of `racket`.
However, the simple program above does work fine this way, even if it does nothing GUI-related.

`raco exe main.rkt` produces a *failing executable* as described above.
`raco exe --gui main.rkt` seems to work fine.
