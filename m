From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitkraken: 4.2.1 -> 4.2.2 & fix missing gsettings schemas
Date: Sun, 10 Feb 2019 17:46:27 +0000
Message-ID: <55308.rc255347475@nixpkgs.nixlore.dev>
In-Reply-To: <55308.rc255328473@nixpkgs.nixlore.dev>
References: <55308@nixpkgs.nixlore.dev> <55308.rc255328473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55308#discussion_r255347475
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -85,7 +85,9 @@ stdenv.mkDerivation rec {
>      rm -rf bin/gitkraken share/lintian
>      cp -av share bin $out/
>      popd
> -    ln -s $out/share/gitkraken/gitkraken $out/bin/gitkraken
> +
> +    makeWrapper $out/share/gitkraken/gitkraken $out/bin/gitkraken \
> +      --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH

@Mic92 Thanks for the feedback. I've updated it.
