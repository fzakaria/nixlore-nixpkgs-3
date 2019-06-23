From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't find ar
Date: Sun, 23 Jun 2019 13:47:54 +0000
Message-ID: <55995.c504754044@nixpkgs.nixlore.dev>
In-Reply-To: <55995@nixpkgs.nixlore.dev>
References: <55995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55995#issuecomment-504754044
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually `ar` gets pulled in by nix-shell independent of what you tell nix-shell to do. Even `nix-shell -p bash` will pull in `binutils` and `ar` along with it.
Still as cabal-install is in the global package set, I guess it ought to work without entering a nix-shell first.
