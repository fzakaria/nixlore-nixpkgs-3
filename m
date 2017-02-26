From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sun, 26 Feb 2017 18:24:42 +0000
Message-ID: <14874.c282575732@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-282575732
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this was fixed by https://github.com/NixOS/nix/pull/994#issuecomment-234727352 & merged in nixpkgs in https://github.com/NixOS/nixpkgs/issues/17804 — I still get the `/nix/…/xz: (stdin): File format not recognized error: unexpected end-of-file` errors but with `--keep-going` (or `-K` for short) stuff continues to download/build and so I just rerun `nix-build` once or twice more to clean up the ones that broke and it eventually completes successfully.
