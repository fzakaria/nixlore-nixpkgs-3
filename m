From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskell-generic-builder: Add option to disable library-for-ghci
Date: Tue, 02 Apr 2019 06:59:21 +0000
Message-ID: <58743.c478869886@nixpkgs.nixlore.dev>
In-Reply-To: <58743@nixpkgs.nixlore.dev>
References: <58743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58743#issuecomment-478869886
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone wants to try to reproduce this, you can do so with the Termonad repository.  You can run the following commands:

```console
$ git clone git@github.com:cdepillabout/termonad.git
$ cd termonad
$ git checkout show-problem-with-doctest
$ nix-build
```

Running the doctests for the `termonad` derivation should take a few hours.  Instead, if you build `termonad` with `stack`, the doctests should only take a few seconds to run.
