From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vivaldi: add support for proprietary codecs
Date: Mon, 26 Jun 2017 22:59:42 +0000
Message-ID: <26842.rc124142733@nixpkgs.nixlore.dev>
In-Reply-To: <26842.patch.93050a312060@nixpkgs.nixlore.dev>
References: <26842@nixpkgs.nixlore.dev> <26842.patch.93050a312060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26842#discussion_r124142733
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

Not when overriding buildPhase. [There's a couple packages doing the same thing.](https://github.com/NixOS/nixpkgs/search?utf8=✓&q=runhook+prebuild&type=)
