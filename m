From: "0xAdk" <0xAdk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-16, add darwin support
Date: Tue, 15 Dec 2026 13:56:05 +0000
Message-ID: <602756.rc4930525338@nixpkgs.nixlore.dev>
In-Reply-To: <602756.patch.7a1c5f402e4b@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev> <602756.patch.7a1c5f402e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756#discussion_r4930525338
X-GitHub-Login: 0xAdk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215135605.8NrcgpxZE8ffdC6hKjW7CThlL0_ALjRCcipeVnmQPnA@z>

> diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
> @@ -6,60 +6,94 @@
> [...]
> +      "''${gappsWrapperArgs[@]}" \
> +      --run "export CA_ASSET_DIR=\''${CA_ASSET_DIR:-"$out/share/circuit-artist/assets"}" \
> +      --run 'export CA_DATA_DIR=''${CA_DATA_DIR:-''${XDG_DATA_HOME:-~/.local/share}/circuit-artist}'
> +    wrapProgram "$out/bin/circuit-artist-cli" \
> +      --set-default CA_ASSET_DIR "$out/share/circuit-artist/assets"
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    makeWrapper "$out/Applications/Circuit Artist.app/Contents/MacOS/ca" "$out/bin/circuit-artist"

How is this different from creating a symlink?
