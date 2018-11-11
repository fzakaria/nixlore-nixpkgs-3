From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use of meta.tests causes evaluation errors
Date: Sun, 11 Nov 2018 13:15:59 +0000
Message-ID: <50230.c437669409@nixpkgs.nixlore.dev>
In-Reply-To: <50230@nixpkgs.nixlore.dev>
References: <50230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50230#issuecomment-437669409
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau It appears to be also checked a second time in `nix` itself for *some* (but not all) operations: https://github.com/NixOS/nix/blob/f6a3dfe4e06980b2d060fd1a646cb5ca20f29779/src/nix-env/nix-env.cc#L872

This means either we need to change `nix`, or we need to use `passthru`. I'm opening an issue on `nix` for more thought on this.
