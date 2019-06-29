From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: widevine-support, fixed ffmpeg-support
Date: Sat, 29 Jun 2019 00:09:22 +0000
Message-ID: <63907.rc298778487@nixpkgs.nixlore.dev>
In-Reply-To: <63907.patch.cbbd10cb837a@nixpkgs.nixlore.dev>
References: <63907@nixpkgs.nixlore.dev> <63907.patch.cbbd10cb837a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63907#discussion_r298778487
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -76,7 +77,11 @@ in stdenv.mkDerivation rec {
> [...]
>      done
>      wrapProgram "$out/bin/vivaldi" \
> -      --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/
> +      --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/ \
> +      ${stdenv.lib.optionalString enableWidevine "--suffix LD_LIBRARY_PATH : ${libPath}"}
> +  '' + stdenv.lib.optionalString enableWidevine ''
> +    rm $out/opt/vivaldi/libwidevinecdm.so
> +    ln -s ${vivaldi-widevine}/lib/libwidevinecdm.so $out/opt/vivaldi/libwidevinecdm.so

`$out/opt/vivaldi` -> `$out/opt/${vivaldiName}` for the same reason.
