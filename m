From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atlauncher: 3.4.42.0 -> 3.4.43.1, fix darwin build
Date: Mon, 30 Nov 2026 19:24:14 +0000
Message-ID: <595266.rc4744294805@nixpkgs.nixlore.dev>
In-Reply-To: <595266.rc4743284657@nixpkgs.nixlore.dev>
References: <595266@nixpkgs.nixlore.dev> <595266.rc4743284657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595266#discussion_r4744294805
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130192414.5wVjpmA33M2MDmc-_odT_E6934zqhR4ztXDw5pfqFls@z>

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

https://github.com/user-attachments/assets/e463d5ae-5066-428e-9556-f9b8e5a9a838
https://github.com/user-attachments/assets/72dae3ee-05b2-47a9-8631-da2e7a44012c
https://github.com/user-attachments/assets/fcdf7d12-273e-45a1-9e22-45d1cb0bb069

No issues so far. Anything specific I should test?
