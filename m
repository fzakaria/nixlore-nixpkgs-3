From: "plumps" <plumps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: odfpy build broken
Date: Sat, 03 Feb 2018 14:15:56 +0000
Message-ID: <33362.c362811791@nixpkgs.nixlore.dev>
In-Reply-To: <33362@nixpkgs.nixlore.dev>
References: <33362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33362#issuecomment-362811791
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh

Nope c1d9aff56e0ae52ee4705440fe09291a51e91977 leads to

broken build for
```
nix-build '<nixpkgs>' -A python2.pkgs.odfpy

nix-shell -p nix-info --run nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16, channels(root): "nixos-17.09.2905.c1d9aff56e0", channels(plumps): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```
My guess would be 6484eac5b2e38490724d9df3079e736605c7eeb6 missing in 17.09.
