From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python buildEnv does not work for python packages outside of nixpkgs
Date: Wed, 17 Aug 2016 08:32:46 +0000
Message-ID: <17785.c240348025@nixpkgs.nixlore.dev>
In-Reply-To: <17785@nixpkgs.nixlore.dev>
References: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785#issuecomment-240348025
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `builtins.toPath` with the sandbox turned off doesn't work either. 

Furthermore, why would that work. Its just a path that happens to be a store path. But Nix doesn't know that right, to Nix it can be any path. Also, it likely would need the .drv because it cannot determine from just a hash what was needed to build it. But, it can at least check for the .drv in the store. @copumpkin , do you have an idea? Can you pass a store path with `--arg` and use it as a derivation?
