From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-linux ghostscript-9.50 broken on hydra
Date: Wed, 08 Jan 2020 17:03:48 +0000
Message-ID: <76051.c572163388@nixpkgs.nixlore.dev>
In-Reply-To: <76051@nixpkgs.nixlore.dev>
References: <76051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76051#issuecomment-572163388
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got nixpkgs-master on the aarch64-linux community builder, and doing `nix-build -A ghostscript` or `ghostscriptX` has it copy from cache.nixos.org. And doing `--check` results in a successful builds.

Perhaps under a great load this fails due to timing related issues :grey_question: 
Still seeing a cached failure https://hydra.nixos.org/build/109693062, but from looking in history it has since been successful https://hydra.nixos.org/build/109469256.
It doesn't even take long to build on the builder (around 1m 52 seconds).
