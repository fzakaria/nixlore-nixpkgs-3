From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Nix store via SSH
Date: Tue, 07 Jan 2020 20:54:21 +0000
Message-ID: <76860.c571766814@nixpkgs.nixlore.dev>
In-Reply-To: <76860@nixpkgs.nixlore.dev>
References: <76860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76860#issuecomment-571766814
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst for me it is not a SSH issue per se - nix-build is is copying stuff via ssh as expected.

To me it seems as if this call to `nix-build`:
https://github.com/NixOS/nixpkgs/blob/82875a20ba444110396f95537b18247898e40e22/nixos/modules/installer/tools/nixos-rebuild.sh#L147
should be prepended with `NIX_SSHOPTS=$SSH_OPTS `

But given that `nixos-rebuild` calls an updated version of itself before it reaches this line, hacking/testing here is not trivial.
