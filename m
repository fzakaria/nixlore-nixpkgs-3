From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Mon, 16 Jul 2018 08:38:42 +0000
Message-ID: <43444.r137337593@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#pullrequestreview-137337593
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't use `recurseIntoAttrs`. It seems like a bad idea to show packages to users in `nix-env` that they actually can't use in `nix-env`.

Hydra builds can be enabled by adding an appropriate entry to `release.nix`, similar to this one: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L168
