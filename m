From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: fix connections to Jellyfin 12+
Date: Tue, 15 Dec 2026 00:06:12 +0000
Message-ID: <602548.rc4922220382@nixpkgs.nixlore.dev>
In-Reply-To: <602548.rc4921860751@nixpkgs.nixlore.dev>
References: <602548@nixpkgs.nixlore.dev> <602548.rc4921860751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602548#discussion_r4922220382
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -31,6 +32,22 @@ buildDotnetModule (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/Lidarr/Lidarr/commit/f03db6a885f3ef1bef4b1d5c4f1e6d2a1ec8d8b6.patch";
> +      hash = "sha256-JIZk1NEBhHs0hWQTqFx+evOFyziW5mwMIGPfkzT2y5w=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/Lidarr/Lidarr/commit/77de65260250020be99e417b027752b1f1730c08.patch";
> +      hash = "sha256-xa11hiJDbzRPhzeTQrLjz0xZ6Rz4gemyl0HLC7UDdv4=";
> +    })

The recommendation to prefer `fetchpatch2` is somewhat disputed (e.g. [see this discussion](https://github.com/NixOS/nixpkgs/pull/406131#issuecomment-3288561990)). `fetchpatch` already strips the index lines that require `?full_index=1` with `fetchpatch2`. Only patches that rename or move files potentially benefit from `fetchpatch2`, but these are not.
