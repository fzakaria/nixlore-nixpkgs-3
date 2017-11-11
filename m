From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: 6.10.1 -> 6.11
Date: Sat, 11 Nov 2017 10:44:37 +0000
Message-ID: <31017.c343656004@nixpkgs.nixlore.dev>
In-Reply-To: <31017@nixpkgs.nixlore.dev>
References: <31017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31017#issuecomment-343656004
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting.
The build also fails for me on the current master-branch. However, switching back to my `racket-6.11`-branch, which is one commit ahead of 25515ce9280dcb90cffc3fbd15e4ab2ac8ec0e38, works fine. There must be a change in one of the depending packages.
Funfact: Compiling the old nix expression for 6.10.1 on the current master-branch fails with the exact same error. So someone has pushed something with breaks racket without `nox-review`ing it first.

The issue has some similarities with racket/racket#1638.
