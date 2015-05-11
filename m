From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 09:45:22 +0000
Message-ID: <7801.c100835708@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100835708
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't need to be added to `all-packages.nix`, the assert will work correctly as is, it enforces that for `legacyGUI` to be enabled that `withGUI` must be enabled and `wxGTK` must not be null.  It only matters that `mkvtoolnix-cli` must override/disable `withGUI` in `all-packages.nix`.  If `withGUI` is disabled, then the if statement in `configureFlags` will never pass the `legacyGUI` flag regardless of whether it is enabled or not.

As far as disabling  `legacyGUI` by default, it can't be done cleanly yet, there are upstream fixes needed to the build system that I previously described.
