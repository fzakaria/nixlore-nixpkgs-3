From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartgithg: 18.2.4 -> 18.2.9
Date: Wed, 31 Jul 2019 05:37:01 +0000
Message-ID: <65473.rc309045045@nixpkgs.nixlore.dev>
In-Reply-To: <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
References: <65473@nixpkgs.nixlore.dev> <65473.patch.c089c155df98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65473#discussion_r309045045
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
>        --prefix SMARTGITHG_JAVA_HOME : ${jre}
>      sed -i '/ --login/d' ${pkg_path}/bin/smartgit.sh
>      patchShebangs $out
> +    wrapGAppsHook

This is ran automatically on the binaries. However in this case we will have two wrappers created by `makeWrapper`

We can work around this by setting `dontWrapGApps = true;` and using the array of arguments
it would pass to `wrapProgram` manually in the `makeWrapper` call above.

See
* https://github.com/NixOS/nixpkgs/blob/10c103614f3074877337d4627ff1b0a1f4984864/pkgs/applications/editors/typora/default.nix#L44

for an example.
