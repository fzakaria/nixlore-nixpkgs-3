From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Statically link executables for haskell packages by default
Date: Wed, 06 Sep 2017 07:35:08 +0000
Message-ID: <29011.c327400853@nixpkgs.nixlore.dev>
In-Reply-To: <29011@nixpkgs.nixlore.dev>
References: <29011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29011#issuecomment-327400853
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it comes to optimizing the size of the run-time closure, then I'd rather see `ghc`'s base libraries put into a separate output so that dynamically linked executables no longer need the entire compiler. Technically speaking, static linking does not reduce the closure size -- it increases it.
