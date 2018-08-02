From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Fix mpv 0.29.0 on macOS and disable OpenAL
Date: Thu, 02 Aug 2018 17:25:32 +0000
Message-ID: <44368.rc207309030@nixpkgs.nixlore.dev>
In-Reply-To: <44368.patch.69ed31a57b1f@nixpkgs.nixlore.dev>
References: <44368@nixpkgs.nixlore.dev> <44368.patch.69ed31a57b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44368#discussion_r207309030
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -93,6 +93,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "0i2nl65diqsjyz28dj07h6d8gq6ix72ysfm0nhs8514hqccaihs3";
>    };
>  
> +  # FIXME: Remove this patch for building on macOS if it gets released in
> +  # the future.
> +  patches = optional stdenv.isDarwin (fetchpatch {
> +    url = https://patch-diff.githubusercontent.com/raw/mpv-player/mpv/pull/6040.patch;

IIRC this is not a good url to use. For instance if you rebase or add commits the sha256 will change. Instead , you should refer to the commit rev like:

https://github.com/mpv-player/mpv/commit/dc553c8cf4349b2ab5d2a373ad2fac8bdd229ebb.patch
