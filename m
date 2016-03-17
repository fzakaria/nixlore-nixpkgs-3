From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add "cabal clean" invocation to Haskell's generic builder
Date: Thu, 17 Mar 2016 18:14:08 +0000
Message-ID: <13893.c198010705@nixpkgs.nixlore.dev>
In-Reply-To: <13893@nixpkgs.nixlore.dev>
References: <13893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13893#issuecomment-198010705
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the general purpose builder is the right place to implement this functionality. Instead, `cabal2nix`-generated local-source builds should probably use `filterSource` (or something similar), as it was discussed in https://github.com/NixOS/cabal2nix/issues/112. This would have the added benefit that Nix doesn't even copy the undesirable files into the build sandbox (which can save significant amounts of RAM and time for large projects).
