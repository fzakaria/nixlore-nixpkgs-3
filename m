From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed-output syntax for NIX_PATH entries
Date: Sat, 09 May 2026 15:27:30 +0000
Message-ID: <31939.c4412868068@nixpkgs.nixlore.dev>
In-Reply-To: <31939@nixpkgs.nixlore.dev>
References: <31939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31939#issuecomment-4412868068
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified against Nix 2.34.6 / Determinate Nix 3.20.0 (2026-05): NIX_PATH still has no hash-pinning syntax and continues to rely on `tarball-ttl` for caching. In practice this need is now covered by flakes (`flake.lock` pins inputs by hash), or by `builtins.fetchTarball { url = ...; sha256 = ...; }` inside a `.nix` file. Closing as effectively superseded — feel free to reopen (ideally on NixOS/nix) if someone still relies on legacy NIX_PATH for reproducibility.
