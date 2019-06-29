From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: widevine-support, fixed ffmpeg-support
Date: Sat, 29 Jun 2019 00:08:41 +0000
Message-ID: <63907.rc298778432@nixpkgs.nixlore.dev>
In-Reply-To: <63907.patch.cbbd10cb837a@nixpkgs.nixlore.dev>
References: <63907@nixpkgs.nixlore.dev> <63907.patch.cbbd10cb837a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63907#discussion_r298778432
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -50,8 +51,8 @@ in stdenv.mkDerivation rec {
>        --set-rpath "${libPath}" \
>        opt/${vivaldiName}/vivaldi-bin
>    '' + stdenv.lib.optionalString proprietaryCodecs ''
> -    sed -i '/^VIVALDI_FFMPEG_FOUND/ a \
> -    checkffmpeg "${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so"' opt/${vivaldiName}/vivaldi
> +    sed -i '/^if \[ "$VIVALDI_FFMPEG_FOUND/i \
> +      VIVALDI_FFMPEG_FOUND=YES\nCACHED_FFMPEG=${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so' opt/${vivaldiName}/vivaldi

`opt/${vivaldiName}/vivaldi` -> `opt/${vivaldiName}/${vivaldiName}` for compatibility with snapshots. Or fixing the symlink from `opt/${vivaldiName}/${vivaldiName}` to `opt/${vivaldiName}/vivaldi`.
