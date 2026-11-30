From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Mon, 30 Nov 2026 18:53:29 +0000
Message-ID: <595266.rc4743922703@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743284657@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743284657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4743922703
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130185329.TCM1y3Qgn7jzZzsEzC4oOW338fd0aBXXRdgTShCvVmA@z>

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

I see.

FWIW, dropping these libraries won't break the build, but break functionality at runtime within minecraft (or the launcher).
