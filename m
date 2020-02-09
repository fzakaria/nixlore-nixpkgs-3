From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Force instaling binary packages only
Date: Sun, 09 Feb 2020 03:14:43 +0000
Message-ID: <79483.c583800124@nixpkgs.nixlore.dev>
In-Reply-To: <79483@nixpkgs.nixlore.dev>
References: <79483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79483#issuecomment-583800124
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run `nix-env --prebuilt-only` when installing packages, it will fail if it cannot find the package from a binary cache, rather than falling back to compiling from src.  See `nix-env --help` for details.

A similar option does not exist on `nix-build`, as far as I can tell from reading the src.
