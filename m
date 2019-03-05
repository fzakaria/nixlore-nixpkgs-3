From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkit: move to aliases
Date: Tue, 05 Mar 2019 20:27:18 +0000
Message-ID: <56892.r210902205@nixpkgs.nixlore.dev>
In-Reply-To: <56892@nixpkgs.nixlore.dev>
References: <56892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56892#pullrequestreview-210902205
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual changes to `haskell-packages.nix` are problematic. We need a process that ensures that subsequent runs of `hackage2nix` will not undo those changes. The best way to accomplish that is to make the necessary modifications in `cabal2nix` *first* and then to re-generate that file by actually running `hackage2nix`.
