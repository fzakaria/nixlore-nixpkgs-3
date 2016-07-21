From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-ghc: fix darwin issue
Date: Thu, 21 Jul 2016 11:05:00 +0000
Message-ID: <17145.c234223106@nixpkgs.nixlore.dev>
In-Reply-To: <17145@nixpkgs.nixlore.dev>
References: <17145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17145#issuecomment-234223106
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appending a full-blown shell  command to $configureFlags violates the assumption that this variable contains a list of flags, i.e. the change relies on magic knowledge that $configureFlags is only going to be used in places where this kind of hack actually works. Personally, I'd rather have a clean solution for the problem, even if it means re-compiling all packages.

Also, can you please share a concrete test case how to reproduce the issue this patch fixes? Which build used to fail does now work with the patch applied?
