From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: fix build
Date: Wed, 31 Jul 2019 12:47:45 +0000
Message-ID: <65637.rc309199477@nixpkgs.nixlore.dev>
In-Reply-To: <65637.patch.f76d28d1e59c@nixpkgs.nixlore.dev>
References: <65637@nixpkgs.nixlore.dev> <65637.patch.f76d28d1e59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65637#discussion_r309199477
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18609,7 +18609,7 @@ in
>  
>    spotifyd = callPackage ../applications/audio/spotifyd {
>      withALSA = stdenv.isLinux;
> -    withPulseAudio = config.pulseaudio or true;

This seems wrong to me. We should enable pulseaudio by default. Or is there a reason it's disabled?
