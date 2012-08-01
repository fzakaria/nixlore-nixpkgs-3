From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Haskell snap
Date: Wed, 01 Aug 2012 10:51:16 +0000
Message-ID: <74.c7424113@nixpkgs.nixlore.dev>
In-Reply-To: <74@nixpkgs.nixlore.dev>
References: <74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74#issuecomment-7424113
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't mix `default.nix` and `version-number.nix` files in the same directory. If a package is provided in more than one version, then _all_ related files should use the version-number-style file name. Similarly, the attribute names in `haskell-packages.nix` should be consistent, i.e. there should be one `package_x_y_z` attribute per version, and one `package = self.package_x_y_z` attribute that redirects to the latest (or most stable) version that other packages should refer to by default.
