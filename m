From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5,kde,kde-frameworks: update
Date: Tue, 31 Mar 2020 10:24:43 +0000
Message-ID: <83435.rc400804043@nixpkgs.nixlore.dev>
In-Reply-To: <83435.patch.31018242a426@nixpkgs.nixlore.dev>
References: <83435@nixpkgs.nixlore.dev> <83435.patch.31018242a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83435#discussion_r400804043
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/default.nix b/pkgs/desktops/plasma-5/plasma-workspace/default.nix
> @@ -44,7 +44,7 @@ mkDerivation {
>  
>    patches = [
>      ./0001-startkde.patch
> -    ./0002-absolute-wallpaper-install-dir.patch
> +#    ./0002-absolute-wallpaper-install-dir.patch #TODO(bachp): check if this is needed https://github.com/KDE/plasma-workspace/blob/Plasma/5.18/sddm-theme/theme.conf.cmake

This patch is needed to set the correct absolute path to the SDDM theme wallpaper.
