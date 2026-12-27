From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:56:18 +0000
Message-ID: <604033.rc5064772429@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.8d2f6f8a5048@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.8d2f6f8a5048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064772429
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227055618.XkPLBkxFLOT6NJSkdJtHcXcLZG-DFg-X6mS4umjuQVE@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -18,30 +19,46 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -  nativeBuildInputs = [
> -    wrapGAppsHook3
> -    gobject-introspection
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [
> +    # upstream hardcodes "/Users/<user>/Library/Application Support" as the
> +    # config dir on darwin, ignoring $XDG_CONFIG_HOME; use the same XDG
> +    # directory as the Linux build
> +    ./darwin-posix-config.patch

```suggestion
```
