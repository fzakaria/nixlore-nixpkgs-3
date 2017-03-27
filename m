From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading replaced ghc-with-packages with ghc
Date: Mon, 27 Mar 2017 10:07:54 +0000
Message-ID: <23237.c289410490@nixpkgs.nixlore.dev>
In-Reply-To: <23237@nixpkgs.nixlore.dev>
References: <23237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23237#issuecomment-289410490
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot re-produce this. I'm using `master` at 6c116b86ebab9b0975e625fa99b49b73239c8529:

~~~~
~/.nix-defexpr $ nix-env -p /tmp/test -q
ghc-8.0.2-with-packages
~/.nix-defexpr $ nix-env -p /tmp/test -u --always
~/.nix-defexpr $ nix-env -p /tmp/test -q
ghc-8.0.2-with-packages
~~~~

If this has happened on your machine, then it's almost certainly a consequence of some peculiar override you have configured, i.e. Nixpkgs proper does not do this.
