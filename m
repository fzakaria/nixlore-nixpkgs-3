From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonora: init at 0.55.0
Date: Fri, 18 Dec 2026 17:38:27 +0000
Message-ID: <603458.r6415231925@nixpkgs.nixlore.dev>
In-Reply-To: <603458@nixpkgs.nixlore.dev>
References: <603458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603458#pullrequestreview-6415231925
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218173827.e9kKdvkCMsNTHH5J8L-zfa9JMAKLP7ox9veZjCbxnqo@z>

Two small suggestions:

1. **Add the missing `cc-by-sa-40` license.** `assets/icons/common/listenbrainz.svg` is CC BY-SA 4.0 (see `assets/icons/common/LICENSE` and `docs/THIRD-PARTY.md`), but `meta.license` currently only lists `cc-by-40` among the CC licenses. Adding `cc-by-sa-40` there would make the metadata match the shipped assets.

2. **Consider installing the upstream license notices.** Upstream's own `flake.nix` installs `COPYING`, `docs/THIRD-PARTY.md`, `assets/fonts/LICENSE.txt`, and the `assets/icons/*/LICENSE` files under `$out/share/licenses/sonora`, whereas this package currently installs only the desktop file, icons, and completions. Several bundled assets require attribution (OFL, CC BY 4.0, CC BY-SA 4.0), so preserving that block in `postInstall` would be nice. For example:

   ```nix
   install -Dm644 COPYING "$out/share/licenses/sonora/COPYING"
   install -Dm644 docs/THIRD-PARTY.md "$out/share/licenses/sonora/THIRD-PARTY.md"
   install -Dm644 assets/fonts/LICENSE.txt "$out/share/licenses/sonora/LICENSE.Inter"
   for license in assets/icons/*/LICENSE; do
     pack="$(basename "$(dirname "$license")")"
     install -Dm644 "$license" "$out/share/licenses/sonora/icons/LICENSE.$pack"
   done
   install -Dm644 assets/icons/LICENSE "$out/share/licenses/sonora/icons/LICENSE"
   ```
