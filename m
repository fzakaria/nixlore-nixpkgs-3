From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Mon, 30 Dec 2019 03:30:57 +0000
Message-ID: <14472.c569572392@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-569572392
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `locate` is a bit of a false analogy.  It indexes impure things outside the nix store, so it makes sense for it to have a service that updates its backing DB periodically.

`apropos` and `whatis`, conversely, are only about searching man pages for installed commands.  Since the set of installed commands is fixed under `nix` (only changed by `nixos-update` and `nix-env`), we should be able to create a fixed backing DB for each generation / profile (when each of those two commands is run) and never need a service to update it.
