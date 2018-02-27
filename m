From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Tue, 27 Feb 2018 15:48:13 +0000
Message-ID: <24717.c368923430@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-368923430
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kballard I believe I answered your question about why this happens in my earlier comment [above](#issuecomment-336509696).

It doesn't make a difference because `nix-env` uses the `meta.outputsToInstall` attribute to determine what components it installs, and this is the same `[ "out" ]` value whether you use `nixpkgs.tmux` or `nixpkgs.tmux.man` (see the [source code for the `derivation` function](../../nix/blob/1.11-maintenance/corepkgs/derivation.nix) for full details).
