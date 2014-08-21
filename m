From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-mtl-2.2.1 doesn't build
Date: Thu, 21 Aug 2014 12:16:52 +0000
Message-ID: <3708.c52911762@nixpkgs.nixlore.dev>
In-Reply-To: <3708@nixpkgs.nixlore.dev>
References: <3708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3708#issuecomment-52911762
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`transformers` is a core library since GHC 7.8.x: version 0.3.0.0 is shipped with the compiler. This means that it's virtually impossible to update to a newer version of that package. The relevant part of that configuration lives in `pkgs/top-level/haskell-defaults.nix`. There you'll see that GHC 7.9.x is the only recent compiler that can build mtl 2.2.x.
