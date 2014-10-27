From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Mon, 27 Oct 2014 15:27:17 +0000
Message-ID: <4666.c60611720@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60611720
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the best way to do is like @Fuuzetsu has said.
We have to make a warning if `cabal install` was used, and wait for a flag `--yes-I-really-want-this` (or smth) to really do it.
When users are calling `cabal sandbox init` we should make a warning about `nix-shell` or `--yes-I-really-want-this`.
In both situations we have to provide important information and a refer to wiki/man/etc where this will be explained (why we did it such way and how it's the best way to do it in nixos)
