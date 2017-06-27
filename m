From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vivaldi: add support for proprietary codecs
Date: Tue, 27 Jun 2017 10:30:09 +0000
Message-ID: <26842.rc124237230@nixpkgs.nixlore.dev>
In-Reply-To: <26842.patch.93050a312060@nixpkgs.nixlore.dev>
References: <26842@nixpkgs.nixlore.dev> <26842.patch.93050a312060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26842#discussion_r124237230
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -40,7 +40,18 @@ stdenv.mkDerivation rec {
> [...]
> +    if [[ "$chromium_version" != "${vivaldi-ffmpeg-codecs.version}" ]]; then
> +      echo "Chromium version mismatch between vivaldi ($chromium_version) and vivaldi-ffmpeg-codecs (${vivaldi-ffmpeg-codecs.version})!"
> +      exit 1
> +    fi
> +  '';
> +
>    buildPhase = ''
> +    runHook preBuild

I'd like to be able to override the check. It's very unpleasant to compile vivaldi-ffmpeg-codecs (extracting the 3.5 GB of code and building the gn tools takes ages) and the ffmpeg library doesn't seem to change too often.
