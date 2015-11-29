From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependencies in Haskell environment for clash-prelude
Date: Sun, 29 Nov 2015 15:02:22 +0000
Message-ID: <11334.c160421267@nixpkgs.nixlore.dev>
In-Reply-To: <11334@nixpkgs.nixlore.dev>
References: <11334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11334#issuecomment-160421267
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commands work:

```
/tmp$ git clone https://github.com/clash-lang/clash-prelude.git

/tmp$ cd clash-prelude/

/tmp/clash-prelude$ cabal2nix . --shell >shell.nix

/tmp/clash-prelude$ nix-shell 

/tmp/clash-prelude$ cabal configure 
Resolving dependencies...
Configuring clash-prelude-0.10.3...

/tmp/clash-prelude$ 
```

It might be worthwhile to check out http://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure, which describes these commands in great detail.
