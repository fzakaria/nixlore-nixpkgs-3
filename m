From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Wed, 14 Oct 2020 15:49:28 +0000
Message-ID: <85703.c708492550@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-708492550
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's that simple. When looking up a hash in the the store, how would Nix determine which tarball to get?

I'm not sure I understand what you say. The store path is determined by the hash of the contents *and* the name suffix. I think Nix will rebuild each different store path independently, but it should be possible to implement an optimization that would copy an existing store path with the same content hash and different name. This could be further optimized with use of hardlinks, similarly to how `nix-store --optimize` works. I need to mention that what I just described will *not* help you when using the current implementation of `fetchCargoTarball` because latter produces slightly different tarballs for different store names. And that is the issue we are discussing here.
