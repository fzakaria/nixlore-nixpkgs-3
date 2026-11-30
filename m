From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Mon, 30 Nov 2026 19:38:56 +0000
Message-ID: <595266.rc4744469611@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743284657@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743284657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4744469611
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130193856.8I0kMhEy3E1pdrjjPNadiUYrWQUdWoLyRqj7_R58jnY@z>

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -64,17 +75,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      runtimeLibraries =
> +        lib.optionals stdenvNoCC.hostPlatform.isLinux [
> +          libglvnd
> +          libpulseaudio
> +          udev
> +          libx11
> +          libxcursor
> +          libxxf86vm

launcher itself and vanilla 26.3 also works as expected. graphics, sound and music are working just fine. Created instances, downloaded modpacks, nothing seems wrong looking at the logs either.

Now I want to play some minecraft instead of fixing packages... :')
