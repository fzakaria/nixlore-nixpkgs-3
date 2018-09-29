From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Sat, 29 Sep 2018 03:19:23 +0000
Message-ID: <30412.c425611532@nixpkgs.nixlore.dev>
In-Reply-To: <30412@nixpkgs.nixlore.dev>
References: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412#issuecomment-425611532
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [fetchcargo.nix](https://github.com/NixOS/nixpkgs/blob/14dbccec78616d9020cb488297446f1c0a92af3d/pkgs/build-support/rust/fetchcargo.nix#L10-L20) we still check whether `Cargo.lock` exists in the current working directory and it fails if the `Cargo.lock` is in a directory above `sourceRoot`.
