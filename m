From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack2nix build broken
Date: Mon, 24 Jun 2019 05:01:15 +0000
Message-ID: <63691.c504858218@nixpkgs.nixlore.dev>
In-Reply-To: <63691@nixpkgs.nixlore.dev>
References: <63691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63691#issuecomment-504858218
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine this is caused by https://github.com/input-output-hk/stack2nix/issues/168.

Short explanation: `stack2nix` uses the `stack` package directly.  `stack` was recently updated to version 2.1.1.  Some of the Haskell APIs changed.  `stack2nix` hasn't been updated to use these new APIs.

For now, I'd recommend just using `stack2nix` built against an older version of `stack`.
