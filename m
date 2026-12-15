From: "0xAdk" <0xAdk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] circuit-artist: 1.0.5-unstable-2026-07-07 -> 1.0.5-unstable-2026-12-16, add darwin support
Date: Tue, 15 Dec 2026 13:54:44 +0000
Message-ID: <602756.rc4930506304@nixpkgs.nixlore.dev>
In-Reply-To: <602756.patch.7a1c5f402e4b@nixpkgs.nixlore.dev>
References: <602756@nixpkgs.nixlore.dev> <602756.patch.7a1c5f402e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602756#discussion_r4930506304
X-GitHub-Login: 0xAdk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215135444.nX8JcIgCYKyiqZkUkrAgfrL8WLc9Kr95cqgX6eODnC0@z>

> diff --git a/pkgs/by-name/ci/circuit-artist/package.nix b/pkgs/by-name/ci/circuit-artist/package.nix
> @@ -6,60 +6,94 @@
> [...]
> +  postFixup = ''
> +    wrapProgram ${
> +      if stdenv.hostPlatform.isDarwin then
> +        ''"$out/Applications/Circuit Artist.app/Contents/MacOS/ca"''
> +      else
> +        ''"$out/bin/circuit-artist"''
> +    } \
> +      "''${gappsWrapperArgs[@]}" \

This is a bit messy. I think it would be better to split this into two separate `wrapProgram` calls. Also, am I correct that `gappsWrapperArgs` isn't actually used when building on darwin?
