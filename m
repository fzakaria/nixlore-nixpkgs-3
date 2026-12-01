From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Tue, 01 Dec 2026 03:05:42 +0000
Message-ID: <595266.rc4748693387@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743284657@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743284657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4748693387
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201030542.grvb_L-YxrOICor4jefD9sew4h0Zu1LidUYG1Vr8fGE@z>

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

Lol

Thanks for all the testing. Given you mentioned that the dyld on macOS doesn't pick these up anyway, it makes sense that the game continues to work just fine.
