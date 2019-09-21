From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifyd: 0.2.11 -> 0.2.14
Date: Sat, 21 Sep 2019 21:50:48 +0000
Message-ID: <69193.rc326875589@nixpkgs.nixlore.dev>
In-Reply-To: <69193.rc326859029@nixpkgs.nixlore.dev>
References: <69193@nixpkgs.nixlore.dev> <69193.rc326859029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69193#discussion_r326875589
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -30,6 +30,8 @@ rustPlatform.buildRustPackage rec {
>      ++ stdenv.lib.optional withPulseAudio libpulseaudio
>      ++ stdenv.lib.optional withPortAudio portaudio;
>  
> +  doCheck = false;

Neither am I. A quick grep shows that nixpkgs is full of `doCheck = false` so I think this solution is OK.
