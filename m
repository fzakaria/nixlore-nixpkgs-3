From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 05:46:43 +0000
Message-ID: <569651.rc4176311752@nixpkgs.nixlore.dev>
In-Reply-To: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4176311752
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004054643.pZCrvvvZXHwIgc9pNMokPlIRWqAWRbkQIMPKcvnKXGM@z>

> diff --git a/pkgs/by-name/ga/gammastep/package.nix b/pkgs/by-name/ga/gammastep/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  withGeoclue ? withGeolocation && stdenv.hostPlatform.isLinux,
> +  geoclue2,
> +  geoclue ? geoclue2,
> +  withAppIndicator ? stdenv.hostPlatform.isLinux,
> +  libayatana-appindicator,
> +}:
> +
> +stdenv.mkDerivation rec {

let's modernize this one too:
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
