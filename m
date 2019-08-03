From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Sat, 03 Aug 2019 12:20:34 +0000
Message-ID: <65473.rc310349876@nixpkgs.nixlore.dev>
In-Reply-To: <65473.rc309045045@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.rc309045045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r310349876
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
>        --prefix SMARTGITHG_JAVA_HOME : ${jre}
>      sed -i '/ --login/d' ${pkg_path}/bin/smartgit.sh
>      patchShebangs $out
> +    wrapGAppsHook

I've changed this to use wrapGappsHook and append to gappsWrapperArgs instead of using `makeWrapper`.
