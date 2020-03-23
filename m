From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy: Create a mopidyPackages set
Date: Mon, 23 Mar 2020 01:25:29 +0000
Message-ID: <82651.rc396175078@nixpkgs.nixlore.dev>
In-Reply-To: <82651.patch.5340ebe08527@nixpkgs.nixlore.dev>
References: <82651@nixpkgs.nixlore.dev> <82651.patch.5340ebe08527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82651#discussion_r396175078
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20495,29 +20495,11 @@ in
> [...]
> -  mopidy-spotify-tunigo = callPackage ../applications/audio/mopidy/spotify-tunigo.nix { };
> -
> -  mopidy-youtube = callPackage ../applications/audio/mopidy/youtube.nix { };
> -
> -  mopidy-soundcloud = callPackage ../applications/audio/mopidy/soundcloud.nix { };
> -
> -  mopidy-musicbox-webclient = callPackage ../applications/audio/mopidy/musicbox-webclient.nix { };
> +  mopidyPackages = callPackage ../applications/audio/mopidy/default.nix {

This should be `callPackages` (see lib/customization.nix).
