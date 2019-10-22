From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "bad substitution" error on darwin
Date: Tue, 22 Oct 2019 06:19:46 +0000
Message-ID: <71625.c544821281@nixpkgs.nixlore.dev>
In-Reply-To: <71625@nixpkgs.nixlore.dev>
References: <71625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71625#issuecomment-544821281
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need recent bash (>=4) as macOS has outdated bash by default.

I'm not sure how nix behaves on macOS, but try either of the following:

1. If you have `$NIX_BUILD_SHELL` environment variable, unset it.
 `unset NIX_BUILD_SHELL; nix-shell -p hello`
2. `export NIX_BUILD_SHELL=$(nix-build -A bashInteractive '<nixpkgs>')/bin/bash; nix-shell -p hello`
3. Update your system bash or install it via nix: `nix-env -iA nixpkgs.bashInteractive`
