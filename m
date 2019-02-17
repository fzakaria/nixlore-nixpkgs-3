From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitkraken: 4.2.1 -> 4.2.2 & fix missing gsettings schemas
Date: Sun, 17 Feb 2019 15:40:34 +0000
Message-ID: <55308.rc257510274@nixpkgs.nixlore.dev>
In-Reply-To: <55308.patch.7022210b3121@nixpkgs.nixlore.dev>
References: <55308@nixpkgs.nixlore.dev> <55308.patch.7022210b3121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55308#discussion_r257510274
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -85,10 +85,14 @@ stdenv.mkDerivation rec {
>      rm -rf bin/gitkraken share/lintian
>      cp -av share bin $out/
>      popd
> +
>      ln -s $out/share/gitkraken/gitkraken $out/bin/gitkraken
> +    # makeWrapper $out/share/gitkraken/gitkraken $out/bin/gitkraken \

I think you forgot to remove these changes.
