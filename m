From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Tue, 15 Dec 2015 15:37:28 +0000
Message-ID: <11737.c164800866@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-164800866
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking about this line, which is close to the lines you are modifying: https://github.com/MatrixAI/nixpkgs/blob/c97643fba6904319dfee4909183d69c73455be15/nixos/modules/config/zram.nix#L102

After your modifications, it doesn't seem like either `pkgs.procps` or `pkgs.gnused` is needed in the `PATH` anymore, so they should be removed (but you should probably keep `pkgs.gnugrep`).
