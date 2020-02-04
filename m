From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Tue, 04 Feb 2020 04:09:04 +0000
Message-ID: <78501.rc374465777@nixpkgs.nixlore.dev>
In-Reply-To: <78501.rc373864404@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.rc373864404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r374465777
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/README.md b/pkgs/build-support/rust/README.md
> @@ -0,0 +1,45 @@
> [...]
> +   false) to `legacyCargoFetcher` (default true), which switches the fetcher
> +   implementation used. Replace `verifyCargoDeps = true;` with
> +   `legacyCargoFetcher = false;` in Rust applications.
> +
> +2. Send a treewide Rust PR that sets `legacyCargoFetcher = true;` in all Rust
> +   applications not using this (which is ~200 of them), with a note to
> +   maintainers to delete if updating the package. Change the default in
> +   `buildRustPackage` to false.

A script that accomplishes this is attached at the bottom.  I have run it on this implementation and verified that it does not cause any rebuilds or change any hashes.  Since it touches 200+ files and causes no rebuilds, my current plan is to let the implementation filter its way through staging -> staging-next -> master, then send the treewide PR to master to reduce merge conflict burden on the maintainers, as mentioned above.

At that point, all of the Rust applications will be explicitly opting into the legacy Cargo fetcher, with a comment to maintainers to delete the attr line on the next update.  

```bash
#!/usr/bin/env zsh
set -euo pipefail
cd ~/src/nixpkgs || exit 1

sed -i 's|^, legacyCargoFetcher.*|, legacyCargoFetcher ? false|' pkgs/build-support/rust/default.nix

for f in $(rg -l 'cargoSha256 = "' **/*.nix); do
    if rg -q 'legacyCargoFetcher = false;' $f; then
        continue
    fi

    sed -i '/cargoSha256 = "/i   # Please delete this line on next update\n  legacyCargoFetcher = true;\n' $f
done
```
