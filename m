From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sat, 16 May 2020 18:02:18 +0000
Message-ID: <87903.c629684736@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629684736
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's avoided because it means that the build graph cannot be determined statically, and you can't answer questions like "what attributes are available in `agdaPackages`?" without doing arbitrary fetches/builds. Practical implications include not working well with `--dry-run` and `nix-env(1)`. I'm afraid I don't know a pointer to a specific central discussion on this, but see e.g. https://github.com/NixOS/nixpkgs/issues/24590#issuecomment-291474018, https://github.com/NixOS/nixpkgs/pull/11319#issuecomment-167248770, https://github.com/NixOS/nixpkgs/issues/87592#issuecomment-627391267.

The approach I would suggest is to have a script (in Nix itself, or Python, or even just a bash script if you really want) that downloads the package index and extracts the package names, URLs and hashes to a JSON file; then you can construct `agdaPackages` from the underlying data with `builtins.fromJSON (builtins.readFile ./packages.json)`.
