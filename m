From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 20:59:14 +0000
Message-ID: <80812.c594165412@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-594165412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, (I read https://nixos.org/nixos/nix-pills/automatic-runtime-dependencies.html and that helped me understand better).

As for the `buildInputs` vs `nativeBuildInputs`, here's a quote from https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies : 

> Since these packages are able to be run at build-time, they are added to the PATH, as described above. But since these packages are only guaranteed to be able to run then, they shouldn't persist as run-time dependencies. This isn't currently enforced, but could be in the future. 

That makes sense with what I understand better only now. However, in our case, the dependencies `openvpn`, `vpnc` and `openconnect` are used in `configureFlags` and they are referenced directly (to their `bin/` path) hence they will always be referenced in the output, no matter that they are added to `nativeBuildInputs` or `buildInputs`. 

I understand now this logic.
