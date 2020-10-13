From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Tue, 13 Oct 2020 16:20:44 +0000
Message-ID: <85703.c707855739@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-707855739
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bhipple If I remember correctly, the name of the tarball in the store does not matter because you use outputHashMode = "flat". The dependency is there because the tarball contains a directory called $name.

Not sure if it's that simple. When looking up a hash in the the store, how would Nix determine which tarball to get?

Maybe the new behavior could be kept by default, but there would be an option to override the name used by ``fetchCargoTarball``?
