From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant doesn't build on unstable
Date: Sun, 10 Feb 2019 18:23:08 +0000
Message-ID: <55527.c462158129@nixpkgs.nixlore.dev>
In-Reply-To: <55527@nixpkgs.nixlore.dev>
References: <55527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55527#issuecomment-462158129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, using `nix build -f https://github.com/NixOS/nixpkgs/archive/ffc604e5579.tar.gz home-assistant` (commit ffc604e5579 is apparently what your unstable refers to) yields a different package (`/nix/store/iqgjd1b3mlk5fgd73m1zn9a6kx5y7y9q-homeassistant-0.86.4`).
Your configuration of the Home Assistant service might add some additional dependencies which cause the build failure. You might want to paste that configuration or, even better, find out which packages are added to `extraComponentPackages`.
