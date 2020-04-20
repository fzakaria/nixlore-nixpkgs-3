From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 20 Apr 2020 16:38:08 +0000
Message-ID: <66277.c616671097@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-616671097
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the https://downloads.haskell.org/~ghc/8.10.1/ghc-8.10.1-aarch64-deb9-linux.tar.xz proposed by @nh2, I have:

- uncompressed: 2.9 GB
- removing all `.o`: 2.8 GB
- then `for i in $(find); do aarch64-unknown-linux-gnu-strip $i; done;`: 1.4 GB.
- then removing all `.p_o`: 1.3 GB.

If `stripping` is an option, it is more effective than removing any other file.
