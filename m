From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Mon, 25 Mar 2019 13:02:52 +0000
Message-ID: <56860.c476186502@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-476186502
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that simple, unfortunately. A `configurePhase` won't help people using `cabal new-build` or `stack` or Autoconf or any number of other schemes one could use to configure additional paths in a build tool.
