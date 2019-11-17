From: "complyue" <complyue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Sun, 17 Nov 2019 17:36:02 +0000
Message-ID: <73443.c554768268@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554768268
X-GitHub-Login: complyue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately seems I come back to the original state of this issue in my linux env, my local project fails build when my overlay for custom GHC is effective, while it builds okay without that overlay.

I reduced my user profile env, deleted old generations of it, then fired `nix-collect-garbage`. then I set `substitute = false` in nix.conf, and now launching nix-shell, it's building from source for many packages besides GHC now, I'd live it spinning for tonight and continue tomorrow.
