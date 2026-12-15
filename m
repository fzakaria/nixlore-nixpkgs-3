From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-16, add darwin support
Date: Tue, 15 Dec 2026 14:29:31 +0000
Message-ID: <602756.rc4931018733@nixpkgs.nixlore.dev>
In-Reply-To: <602756.rc4930525338@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev> <602756.rc4930525338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756#discussion_r4931018733
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215142931.7Pol1b_U31Bdav3lNDnyfrYr-0VR0A3vf_n0Q06B5G8@z>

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

Here it isn't, for some packages it is needed because a symlink straight to a bundle's real binary would lose the Dock icon. Tested and changed it, please take a look.
