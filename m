From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Thu, 22 Jun 2023 12:04:35 +0000
Message-ID: <66277.c1602519489@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-1602519489
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I triggered a build yesterday, and the GHC derivation came back with `du` only reporting 1.4G of size. Might be the strip phase now works better on aarch64, and we're even below the 2G limit that used to be there (now 3G)?

In any case, what about filing a PR dropping that aarch64 conditional in https://github.com/NixOS/nixpkgs/blob/8b56171f6c306e32ae2120dcc534f8d31645f457/pkgs/development/haskell-modules/generic-builder.nix#L37 and see how it goes?
